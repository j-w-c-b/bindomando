[@@@warning "-33"]

open Types_generated
open Ctypes
open Stubs

(* concurrency_policy = unlocked *)
(* errno_policy = ignore_errno *)

module Functions (F : Ctypes.FOREIGN) = struct
  module F = struct
    include F

    let ptr = Ctypes.ptr
    let static_funptr = Ctypes.static_funptr
  end

  open F

  let ts_parser_parse =
    foreign "ts_parser_parse"
      (F.ptr Ts_parser.t
      @-> F.ptr (const Ts_tree.t)
      @-> Ts_input.t
      @-> returning (F.ptr Ts_tree.t))

  let ts_parser_parse_string =
    foreign "ts_parser_parse_string"
      (F.ptr Ts_parser.t
      @-> F.ptr (const Ts_tree.t)
      @-> F.ptr (const char)
      @-> uint32_t
      @-> returning (F.ptr Ts_tree.t))

  let ts_parser_parse_string_encoding =
    foreign "ts_parser_parse_string_encoding"
      (F.ptr Ts_parser.t
      @-> F.ptr (const Ts_tree.t)
      @-> F.ptr (const char)
      @-> uint32_t
      @-> Ts_input_encoding.t
      @-> returning (F.ptr Ts_tree.t))

  let ts_parser_parse_with_options =
    foreign "ts_parser_parse_with_options"
      (F.ptr Ts_parser.t
      @-> F.ptr (const Ts_tree.t)
      @-> Ts_input.t
      @-> Ts_parse_options.t
      @-> returning (F.ptr Ts_tree.t))
end
