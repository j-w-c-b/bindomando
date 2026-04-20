open Ctypes
open Treesitter_sys

type symbol = Ts_symbol.t
type field_id = Ts_field_id.t
type language = Ts_language.t ptr

let language : Ts_language.t ptr typ = ptr Ts_language.t

type parser = Ts_parser.t ptr

type tree = {
  tree_tree : Ts_tree.t ptr;
  mutable tree_text : string option;
}

type query = Ts_query.t ptr
type query_cursor = Ts_query_cursor.t ptr
type decode_function = string -> (Uchar.t * int) option
type symbol_type = Ts_symbol_type.t

module Point = struct
  type t = {
    row : int;
    column : int;
  }

  let read c =
    {
      row = Unsigned.UInt32.to_int (Struct_ts_point.Get.row c);
      column = Unsigned.UInt32.to_int (Struct_ts_point.Get.column c);
    }

  let write o =
    Struct_ts_point.make
      (Unsigned.UInt32.of_int o.row)
      (Unsigned.UInt32.of_int o.column)

  let t : t typ = view ~read ~write Ts_point.t
end

module Range = struct
  type t = {
    start_point : Point.t;
    end_point : Point.t;
    start_byte : int;
    end_byte : int;
  }

  let read c =
    {
      start_point = Point.read (Struct_ts_range.Get.start_point c);
      end_point = Point.read (Struct_ts_range.Get.end_point c);
      start_byte = Unsigned.UInt32.to_int (Struct_ts_range.Get.start_byte c);
      end_byte = Unsigned.UInt32.to_int (Struct_ts_range.Get.end_byte c);
    }

  let write o =
    Struct_ts_range.make
      (Point.write o.start_point)
      (Point.write o.end_point)
      (Unsigned.UInt32.of_int o.start_byte)
      (Unsigned.UInt32.of_int o.end_byte)

  let t : t typ = view ~read ~write Ts_range.t
end

type log_type = Ts_log_type.t
type logger = { log : log_type -> string -> unit }

type node = {
  node : Ts_node.t;
  tree : tree;
}

type tree_cursor = Ts_tree_cursor.t
type query_capture
type quantifier
type query_match
type query_predicate_step_type = Ts_query_predicate_step_type.t
type struct_query_predicate_step
type query_error = Ts_query_error.t
