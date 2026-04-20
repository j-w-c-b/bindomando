open Ctypes
open Ctypes_std_views
open Types
open Treesitter_sys

type t = {
  parser : Types.parser;
  language : Ts_language.t ptr;
}

let null_tree = { tree_tree = from_voidp Ts_tree.t null; tree_text = None }
let null_language = from_voidp Ts_language.t null

let delete ?(from_finaliser = false) self =
  ignore from_finaliser;
  ts_parser_delete self.parser

let make () =
  match ts_parser_new () with
  | p when is_null p -> None
  | p ->
      let parser = { parser = p; language = null_language } in
      Gc.finalise (delete ~from_finaliser:true) parser;
      Some parser

let language self =
  match ts_parser_language self.parser with
  | l when is_null l -> None
  | l -> Some l

let set_language self l =
  if ts_parser_set_language !self.parser l then
    self := { !self with language = l }
  else failwith "Parser version mismatch"

let set_included_ranges self range_list =
  let c_ranges = CArray.of_list Ts_range.t (List.map Range.write range_list) in
  if
    ts_parser_set_included_ranges self.parser (CArray.start c_ranges)
      (Unsigned.UInt32.of_int (CArray.length c_ranges))
  then ()
  else failwith "Invalid ranges"

let included_ranges self =
  let count = allocate uint32_t Unsigned.UInt32.zero in
  let c_ranges = ts_parser_included_ranges self.parser count in
  let c_ranges_array =
    CArray.from_ptr c_ranges (Unsigned.UInt32.to_int !@count)
  in
  CArray.fold_left (fun acc f -> Range.read f :: acc) [] c_ranges_array

let parse_string self ?(old_tree = null_tree) string : Tree.t option =
  match
    ts_parser_parse_string self.parser old_tree.tree_tree
      (char_ptr_of_string string)
      (Unsigned.UInt32.of_int (String.length string))
  with
  | p when is_null p -> None
  | p -> Some { tree_tree = p; tree_text = Some string }

let reset self = ts_parser_reset self.parser

let logger_fn =
  ptr void @-> Ts_log_type.t @-> ptr (const char) @-> returning void

let set_logger self logger =
  let c_logger = Ctypes.make Ts_logger.t in
  let log =
    coerce (Foreign.funptr logger_fn) (static_funptr logger_fn) (fun _ t p ->
        logger.log t (string_of_char_ptr p))
  in

  Struct_ts_logger.Set.payload c_logger null;
  Struct_ts_logger.Set.log c_logger log;
  ts_parser_set_logger self.parser c_logger

let logger self =
  match ts_parser_logger self.parser with
  | p when is_null (p @. Struct_ts_logger.Fields.log) -> None
  | p ->
      let c_payload = !@(p @. Struct_ts_logger.Fields.payload) in
      let c_log = !@(p @. Struct_ts_logger.Fields.log) in
      let c_log =
        coerce (static_funptr logger_fn) (Foreign.funptr logger_fn) c_log
      in
      let log =
       fun log_type str -> c_log c_payload log_type (char_ptr_of_string str)
      in
      Some { log }
