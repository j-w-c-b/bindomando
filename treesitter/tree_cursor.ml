open Ctypes
open Ctypes_std_views
open Types
open Treesitter_sys

type t = {
  tree_cursor : tree_cursor ptr;
  tree : Tree.t;
}

let delete self = ts_tree_cursor_delete self.tree_cursor

let finalize_tree_cursor self =
  Format.eprintf "Deleting tree_cursor %x@." (Obj.magic self.tree_cursor);
  delete self

let make (node : Node.t) =
  let tree_cursor =
    { tree_cursor = addr (ts_tree_cursor_new node.node); tree = node.tree }
  in
  Gc.finalise finalize_tree_cursor tree_cursor;
  tree_cursor

let reset self (node : Node.t) = ts_tree_cursor_reset self.tree_cursor node.node

let current_node self : Node.t =
  { node = ts_tree_cursor_current_node self.tree_cursor; tree = self.tree }

let current_field_name self =
  ts_tree_cursor_current_field_name self.tree_cursor |> string_of_char_ptr

let current_field_id self = ts_tree_cursor_current_field_id self.tree_cursor
let goto_parent self = ts_tree_cursor_goto_parent self.tree_cursor
let goto_first_child self = ts_tree_cursor_goto_first_child self.tree_cursor

let goto_first_child_for_byte self index =
  match
    ts_tree_cursor_goto_first_child_for_byte self.tree_cursor
      (Unsigned.UInt32.of_int index)
  with
  | -1L -> None
  | i -> Some (Int64.to_int i)

let goto_first_child_for_point self goal_point =
  match
    ts_tree_cursor_goto_first_child_for_point self.tree_cursor
      (Point.write goal_point)
  with
  | -1L -> None
  | i -> Some (Int64.to_int i)

let copy self =
  let tree_cursor =
    {
      tree_cursor = addr (ts_tree_cursor_copy self.tree_cursor);
      tree = self.tree;
    }
  in
  Gc.finalise finalize_tree_cursor tree_cursor;
  tree_cursor
