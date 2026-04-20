open Ctypes
open Types

type t = {
  tree_cursor : tree_cursor ptr;
  tree : Tree.t;
}

val make : Node.t -> t
val delete : t -> unit
val reset : t -> Node.t -> unit
val current_node : t -> Node.t
val current_field_name : t -> string
val current_field_id : t -> field_id
val goto_parent : t -> bool
val goto_first_child : t -> bool
val goto_first_child_for_byte : t -> int -> int option
val goto_first_child_for_point : t -> Point.t -> int option
val copy : t -> t
