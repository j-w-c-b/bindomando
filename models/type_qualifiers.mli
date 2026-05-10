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
val parse : Treesitter.Node.t -> t
