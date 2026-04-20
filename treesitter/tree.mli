open Types

type t = tree

val set_text : t -> string -> unit
val copy : t -> t
val delete : t -> unit
val root_node : t -> node
val root_node_with_offset : t -> int -> Point.t -> node
val language : t -> language
val included_ranges : t -> Range.t list
val get_changed_ranges : t -> t -> Range.t list
