open Ctypes
open Types

type t = {
  parser : Types.parser;
  language : Treesitter_sys.Ts_language.t ptr;
}

val make : unit -> t option
val language : t -> language option
val set_language : t ref -> language -> unit
val set_included_ranges : t -> Range.t list -> unit
val included_ranges : t -> Range.t list
val parse_string : t -> ?old_tree:Tree.t -> string -> Tree.t option
val reset : t -> unit
val set_logger : t -> logger -> unit
val logger : t -> logger option
