open Treesitter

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

let none =
  {
    volatile = false;
    const = false;
    restrict = false;
    atomic = false;
    nonnull = false;
    nullable = false;
    noreturn = false;
  }

let parse node =
  Seq.fold_left
    (fun qualifiers node ->
      match Node.text node with
      | "volatile" -> { qualifiers with volatile = true }
      | "const" -> { qualifiers with const = true }
      | "restrict" -> { qualifiers with restrict = true }
      | "atomic" | "_Atomic" -> { qualifiers with atomic = true }
      | "_Nonnull" -> { qualifiers with nonnull = true }
      | "_Nullable" -> { qualifiers with nullable = true }
      | "_Noreturn" -> { qualifiers with noreturn = true }
      | "__extension__" as qualifier ->
          Logs.debug (fun m -> m "Ignoring qualifier %s" qualifier);
          qualifiers
      | s -> failwith ("Unexpected type qualifier " ^ s))
    none
    (Node.named_children_by_type node "type_qualifier")
