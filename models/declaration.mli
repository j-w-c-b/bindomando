type function_declaration = {
  name : string;
  type_id : int;
  attributes : Attribute.t list;
  filename : string;
  docs : string option;
}
[@@deriving show]

type typedef_declaration = {
  name : string;
  type_id : int;
  filename : string;
}
[@@deriving show]

type enum_declaration = {
  tag : string;
  type_id : int;
  qualifiers : Type.Type_qualifiers.t;
  attributes : Attribute.t list;
  filename : string;
}
[@@deriving show]

type struct_declaration = {
  tag : string;
  type_id : int;
  qualifiers : Type.Type_qualifiers.t;
  attributes : Attribute.t list;
  filename : string;
}
[@@deriving show]

type union_declaration = {
  tag : string;
  type_id : int;
  qualifiers : Type.Type_qualifiers.t;
  attributes : Attribute.t list;
  filename : string;
}
[@@deriving show]

type variable_declaration = {
  name : string;
  type_id : int;
  qualifiers : Type.Type_qualifiers.t;
  filename : string;
}
[@@deriving show]

type macro_declaration = {
  name : string;
  value : string;
  filename : string;
  docs : string option;
}
[@@deriving show]

type t =
  | Function of function_declaration
  | Typedef of typedef_declaration
  | Enum of enum_declaration
  | Struct of struct_declaration
  | Union of union_declaration
  | Variable of variable_declaration
  | Macro of macro_declaration
[@@deriving show]

module Map : Map.S with type key = string

type map = t Map.t
