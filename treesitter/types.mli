open Ctypes
open Treesitter_sys

type symbol = Ts_symbol.t
type field_id = Ts_field_id.t
type language = Ts_language.t ptr

val language : Ts_language.t ptr typ

type parser = Ts_parser.t ptr

type tree = {
  tree_tree : Ts_tree.t ptr;
  mutable tree_text : string option;
}

type query = Ts_query.t ptr
type query_cursor = Ts_query_cursor.t ptr
type decode_function = string -> (Uchar.t * int) option
type symbol_type = Ts_symbol_type.t

module Point : sig
  type t = {
    row : int;
    column : int;
  }

  val t : t typ
  val read : Ts_point.t -> t
  val write : t -> Ts_point.t
end

module Range : sig
  type t = {
    start_point : Point.t;
    end_point : Point.t;
    start_byte : int;
    end_byte : int;
  }

  val t : t typ
  val read : Ts_range.t -> t
  val write : t -> Ts_range.t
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

(*type wasm_engine*)
(*type wasm_store*)
(*type wasm_error = { kind : wasm_error_kind; message : string }*)
(*type new_malloc = Unsigned.size_t -> unit Ctypes.ptr*)
(*type new_calloc = Unsigned.size_t -> Unsigned.size_t -> unit ptr*)
(*type new_realloc = unit ptr -> Unsigned.size_t -> unit ptr*)
(*type new_free = unit ptr -> unit*)
