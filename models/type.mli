module Type_qualifiers : sig
  type t = {
    volatile : bool;
    const : bool;
    restrict : bool;
    atomic : bool;
    nonnull : bool;
    nullable : bool;
    noreturn : bool;
  }
  [@@deriving show]

  val none : t
end

type aggregate_field = {
  name : string;
  qualifier : Type_qualifiers.t;
  type_id : int;
  bitfield : int option;
  docs : string option;
}
[@@deriving show]

type type_identifier = {
  name : string;
  id : int;
  filename : string;
}
[@@deriving show]

type enumeration = {
  name : string;
  attributes : Attribute.t list;
  docs : string option;
}
[@@deriving show]

type enum_type = {
  tag : string option;
  id : int;
  enumeration : enumeration list;
  attributes : Attribute.t list;
  filename : string;
  underlying_type_id : int;
  text : string;
  agg_id : int option;
  docs : string option;
}
[@@deriving show]

type aggregate_type = {
  id : int;
  tag : string option;
  fields : aggregate_field list option;
  text : string;
  filename : string;
  docs : string option;
}
[@@deriving show]

type array_type = {
  id : int;
  type_id : int;
  size : int option;
  filename : string;
}
[@@deriving show]

type function_parameter = {
  id : int;
  name : string;
  qualifiers : Type_qualifiers.t;
  attributes : Attribute.t list;
}
[@@deriving show]

type function_return = {
  id : int;
  qualifiers : Type_qualifiers.t;
  attributes : Attribute.t list;
}
[@@deriving show]

type function_type = {
  id : int;
  parameters : function_parameter list;
  return : function_return;
  attributes : Attribute.t list;
  filename : string;
  agg_id : int option;
}
[@@deriving show]

type pointer_type = {
  id : int;  (** Type for this pointer *)
  qualifiers : Type_qualifiers.t;
  type_id : int;  (** Type id of the object pointed to by this pointer *)
  filename : string;
  agg_id : int option;
}
[@@deriving show]

type typedef = {
  id : int;
  name : string;
  type_id : int;
  qualifiers : Type_qualifiers.t;
  attributes : Attribute.t list;
  filename : string;
  docs : string option;
}
[@@deriving show]

(** Representation of a type definition in the C source code *)
type t =
  | Array of array_type
  | Enum of enum_type
  | Function_block of
      pointer_type (* Used in clang, to support ^block() syntax parsing *)
  | Function_pointer of pointer_type
  | Function_type of function_type
  | Type_identifier of type_identifier
  | Pointer of pointer_type
  | Struct of aggregate_type
  | Typedef of typedef
  | Union of aggregate_type
[@@deriving show]

module Map : Map.S with type key = int

type map = t Map.t

val type_id : t -> int
val type_for_name : string -> map -> t
val map_to_depsorted_list : map -> (int * t) list
