open Types

type t = node

val typ : t -> string
val symbol : t -> symbol
val start_byte : t -> int
val start_point : t -> Point.t
val end_byte : t -> int
val end_point : t -> Point.t
val string : t -> string
val is_null : t -> bool
val is_named : t -> bool
val is_missing : t -> bool
val is_extra : t -> bool
val has_changes : t -> bool
val has_error : t -> bool
val parent : t -> t
val child : t -> int -> t option
val field_name_for_child : t -> int -> string option
val field_name_for_named_child : t -> int -> string option
val child_count : t -> int
val named_child : t -> int -> t option
val named_child_count : t -> int
val child_by_field_name : t -> string -> t option
val child_by_field_id : t -> field_id -> t option
val next_sibling : t -> t option
val prev_sibling : t -> t option
val next_named_sibling : t -> t option
val prev_named_sibling : t -> t option
val first_child_for_byte : t -> int -> t option
val first_named_child_for_byte : t -> int -> t option
val descendant_for_byte_range : t -> int -> int -> t option
val descendant_for_point_range : t -> Point.t -> Point.t -> t option
val named_descendant_for_byte_range : t -> int -> int -> t option
val named_descendant_for_point_range : t -> Point.t -> Point.t -> t option
val eq : t -> t -> bool
val text : t -> string
val children : t -> t Seq.t
val named_children : t -> t Seq.t
val named_children_by_field_name : t -> string -> t Seq.t
val named_children_by_type : t -> string -> t Seq.t
