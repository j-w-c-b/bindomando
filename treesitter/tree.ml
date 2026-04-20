open Ctypes
open Types
open Treesitter_sys

type t = tree

let delete self = ts_tree_delete self.tree_tree
let set_text self text = self.tree_text <- Some text

let copy self =
  let tree = { tree_tree = self.tree_tree; tree_text = self.tree_text } in
  Gc.finalise delete tree;
  tree

let root_node self = { node = ts_tree_root_node self.tree_tree; tree = self }

let root_node_with_offset self offset_bytes offset_extent =
  {
    node =
      ts_tree_root_node_with_offset self.tree_tree
        (Unsigned.UInt32.of_int offset_bytes)
        (Point.write offset_extent);
    tree = self;
  }

let language self = ts_tree_language self.tree_tree

let included_ranges self =
  let count = allocate uint32_t Unsigned.UInt32.zero in
  match ts_tree_included_ranges self.tree_tree count with
  | p when is_null p -> []
  | p ->
      let range_array = CArray.from_ptr p (Unsigned.UInt32.to_int !@count) in
      List.map Range.read (CArray.to_list range_array)

let get_changed_ranges old_tree new_tree =
  let count = allocate uint32_t Unsigned.UInt32.zero in
  match
    ts_tree_get_changed_ranges old_tree.tree_tree new_tree.tree_tree count
  with
  | p when is_null p -> []
  | p ->
      let range_array = CArray.from_ptr p (Unsigned.UInt32.to_int !@count) in
      List.map Range.read (CArray.to_list range_array)

(*val print_dot_graph : t -> Out_channel.t -> unit*)
