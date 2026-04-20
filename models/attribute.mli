type access_mode =
  | Read_only
  | Read_write
  | Write_only
  | None_
[@@deriving show]

type access = {
  access_mode : access_mode;
  ref_index : int option;
  size_index : int option;
}
[@@deriving show]

type enum_extensibility =
  | Open
  | Closed
[@@deriving show]

type t =
  | Access of access
  | Counted_by of int
  | Deprecated of string option * string option
  | Enum_extensibility of enum_extensibility
  | Flag_enum
  | Format of string * int * int
  | Malloc of string option * int option
  | Nonnull of int list
  | Nonnull_if_nonzero of int * int * int option
  | Nonstring
  | Null_terminated_string_arg of int option
  | Other of string
  | Returns_nonnull
  | Visibility of string
  | Warn_unused_result
[@@deriving show]

val parse : Treesitter.Node.t -> t list
