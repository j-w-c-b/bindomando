open Ctypes_std_views
open Types
open Treesitter_sys

type t = node

let typ self = ts_node_type self.node |> string_of_char_ptr
let symbol self = ts_node_symbol self.node
let start_byte self = ts_node_start_byte self.node |> Unsigned.UInt32.to_int
let start_point self = Point.read (ts_node_start_point self.node)
let end_byte self = ts_node_end_byte self.node |> Unsigned.UInt32.to_int
let end_point self = Point.read (ts_node_end_point self.node)
let string self = ts_node_string self.node |> string_of_char_ptr
let is_null self = ts_node_is_null self.node
let is_named self = ts_node_is_named self.node
let is_missing self = ts_node_is_missing self.node
let is_extra self = ts_node_is_extra self.node
let has_changes self = ts_node_has_changes self.node
let has_error self = ts_node_has_error self.node
let parent self = { node = ts_node_parent self.node; tree = self.tree }

let child self index =
  match ts_node_child self.node (Unsigned.UInt32.of_int index) with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let field_name_for_child self index =
  match
    ts_node_field_name_for_child self.node (Unsigned.UInt32.of_int index)
  with
  | p when Ctypes.is_null p -> None
  | p -> Some (string_of_char_ptr p)

let child_count self = ts_node_child_count self.node |> Unsigned.UInt32.to_int

let named_child self index =
  match ts_node_named_child self.node (Unsigned.UInt32.of_int index) with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let named_child_count self =
  ts_node_named_child_count self.node |> Unsigned.UInt32.to_int

let child_by_field_name self name =
  match
    ts_node_child_by_field_name self.node (char_ptr_of_string name)
      (String.length name |> Unsigned.UInt32.of_int)
  with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let child_by_field_id self field_id =
  match ts_node_child_by_field_id self.node field_id with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let next_sibling self =
  match ts_node_next_sibling self.node with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let prev_sibling self =
  match ts_node_prev_sibling self.node with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let next_named_sibling self =
  match ts_node_next_named_sibling self.node with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let prev_named_sibling self =
  match ts_node_prev_named_sibling self.node with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let first_child_for_byte self byte =
  match
    ts_node_first_child_for_byte self.node (Unsigned.UInt32.of_int byte)
  with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let first_named_child_for_byte self byte =
  match
    ts_node_first_named_child_for_byte self.node (Unsigned.UInt32.of_int byte)
  with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let descendant_for_byte_range self start_byte end_byte =
  match
    ts_node_descendant_for_byte_range self.node
      (Unsigned.UInt32.of_int start_byte)
      (Unsigned.UInt32.of_int end_byte)
  with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let descendant_for_point_range self start_point end_point =
  match
    ts_node_descendant_for_point_range self.node (Point.write start_point)
      (Point.write end_point)
  with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let named_descendant_for_byte_range self start_byte end_byte =
  match
    ts_node_named_descendant_for_byte_range self.node
      (Unsigned.UInt32.of_int start_byte)
      (Unsigned.UInt32.of_int end_byte)
  with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let named_descendant_for_point_range self start_point end_point =
  match
    ts_node_named_descendant_for_point_range self.node (Point.write start_point)
      (Point.write end_point)
  with
  | node when ts_node_is_null node -> None
  | node -> Some { node; tree = self.tree }

let eq self other = ts_node_eq self.node other.node

let text self =
  match self.tree.tree_text with
  | Some text ->
      let start_byte = start_byte self in
      let end_byte = end_byte self in
      let len = end_byte - start_byte in
      String.sub text start_byte len
  | None -> failwith "No text associated with parse tree"

let children self =
  if is_null self then Seq.empty
  else
    let count = child_count self in
    Seq.unfold
      (fun i ->
        if i = count then None
        else
          match child self i with
          | Some node -> Some (node, i + 1)
          | None -> failwith "node count changed")
      0

let named_children self =
  if is_null self then Seq.empty
  else
    let count = named_child_count self in
    Seq.unfold
      (fun i ->
        if i = count then None
        else
          match named_child self i with
          | Some node -> Some (node, i + 1)
          | None -> failwith "node count changed")
      0

let field_name_for_named_child self index =
  match
    ts_node_field_name_for_named_child self.node (Unsigned.UInt32.of_int index)
  with
  | p when Ctypes.is_null p -> None
  | p -> Some (string_of_char_ptr p)

let named_children_by_field_name node field_name =
  if is_null node then Seq.empty
  else
    let count = named_child_count node in
    let rec find_next_match i =
      if i = count then None
      else if field_name_for_named_child node i = Some field_name then
        match named_child node i with
        | Some node -> Some (node, i + 1)
        | None -> failwith "node count changed"
      else find_next_match (i + 1)
    in
    Seq.unfold find_next_match 0

let named_children_by_type node node_type =
  if is_null node then Seq.empty
  else
    let count = named_child_count node in
    let rec find_next_match i =
      if i = count then None
      else
        match named_child node i with
        | Some child ->
            if typ child = node_type then Some (child, i + 1)
            else find_next_match (i + 1)
        | None -> failwith "node count changed"
    in
    Seq.unfold find_next_match 0
