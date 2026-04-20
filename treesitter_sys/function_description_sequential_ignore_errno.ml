[@@@warning "-33"]

open Types_generated
open Ctypes
open Stubs

(* concurrency_policy = sequential *)
(* errno_policy = ignore_errno *)

module Functions (F : Ctypes.FOREIGN) = struct
  module F = struct
    include F

    let ptr = Ctypes.ptr
    let static_funptr = Ctypes.static_funptr
  end

  open F

  let ts_language_abi_version =
    foreign "ts_language_abi_version"
      (F.ptr (const Ts_language.t) @-> returning uint32_t)

  let ts_language_copy =
    foreign "ts_language_copy"
      (F.ptr (const Ts_language.t) @-> returning (F.ptr (const Ts_language.t)))

  let ts_language_delete =
    foreign "ts_language_delete" (F.ptr (const Ts_language.t) @-> returning void)

  let ts_language_field_count =
    foreign "ts_language_field_count"
      (F.ptr (const Ts_language.t) @-> returning uint32_t)

  let ts_language_field_id_for_name =
    foreign "ts_language_field_id_for_name"
      (F.ptr (const Ts_language.t)
      @-> F.ptr (const char)
      @-> uint32_t
      @-> returning Ts_field_id.t)

  let ts_language_field_name_for_id =
    foreign "ts_language_field_name_for_id"
      (F.ptr (const Ts_language.t)
      @-> Ts_field_id.t
      @-> returning (F.ptr (const char)))

  let ts_language_metadata =
    foreign "ts_language_metadata"
      (F.ptr (const Ts_language.t)
      @-> returning (F.ptr (const Ts_language_metadata.t)))

  let ts_language_name =
    foreign "ts_language_name"
      (F.ptr (const Ts_language.t) @-> returning (F.ptr (const char)))

  let ts_language_next_state =
    foreign "ts_language_next_state"
      (F.ptr (const Ts_language.t)
      @-> Ts_state_id.t
      @-> Ts_symbol.t
      @-> returning Ts_state_id.t)

  let ts_language_state_count =
    foreign "ts_language_state_count"
      (F.ptr (const Ts_language.t) @-> returning uint32_t)

  let ts_language_subtypes =
    foreign "ts_language_subtypes"
      (F.ptr (const Ts_language.t)
      @-> Ts_symbol.t
      @-> F.ptr uint32_t
      @-> returning (F.ptr (const Ts_symbol.t)))

  let ts_language_supertypes =
    foreign "ts_language_supertypes"
      (F.ptr (const Ts_language.t)
      @-> F.ptr uint32_t
      @-> returning (F.ptr (const Ts_symbol.t)))

  let ts_language_symbol_count =
    foreign "ts_language_symbol_count"
      (F.ptr (const Ts_language.t) @-> returning uint32_t)

  let ts_language_symbol_for_name =
    foreign "ts_language_symbol_for_name"
      (F.ptr (const Ts_language.t)
      @-> F.ptr (const char)
      @-> uint32_t
      @-> bool
      @-> returning Ts_symbol.t)

  let ts_language_symbol_name =
    foreign "ts_language_symbol_name"
      (F.ptr (const Ts_language.t)
      @-> Ts_symbol.t
      @-> returning (F.ptr (const char)))

  let ts_language_symbol_type =
    foreign "ts_language_symbol_type"
      (F.ptr (const Ts_language.t)
      @-> Ts_symbol.t
      @-> returning Ts_symbol_type.t)

  let ts_lookahead_iterator_current_symbol =
    foreign "ts_lookahead_iterator_current_symbol"
      (F.ptr (const Ts_lookahead_iterator.t) @-> returning Ts_symbol.t)

  let ts_lookahead_iterator_current_symbol_name =
    foreign "ts_lookahead_iterator_current_symbol_name"
      (F.ptr (const Ts_lookahead_iterator.t) @-> returning (F.ptr (const char)))

  let ts_lookahead_iterator_delete =
    foreign "ts_lookahead_iterator_delete"
      (F.ptr Ts_lookahead_iterator.t @-> returning void)

  let ts_lookahead_iterator_language =
    foreign "ts_lookahead_iterator_language"
      (F.ptr (const Ts_lookahead_iterator.t)
      @-> returning (F.ptr (const Ts_language.t)))

  let ts_lookahead_iterator_new =
    foreign "ts_lookahead_iterator_new"
      (F.ptr (const Ts_language.t)
      @-> Ts_state_id.t
      @-> returning (F.ptr Ts_lookahead_iterator.t))

  let ts_lookahead_iterator_next =
    foreign "ts_lookahead_iterator_next"
      (F.ptr Ts_lookahead_iterator.t @-> returning bool)

  let ts_lookahead_iterator_reset =
    foreign "ts_lookahead_iterator_reset"
      (F.ptr Ts_lookahead_iterator.t
      @-> F.ptr (const Ts_language.t)
      @-> Ts_state_id.t
      @-> returning bool)

  let ts_lookahead_iterator_reset_state =
    foreign "ts_lookahead_iterator_reset_state"
      (F.ptr Ts_lookahead_iterator.t @-> Ts_state_id.t @-> returning bool)

  let ts_node_child =
    foreign "ts_node_child" (Ts_node.t @-> uint32_t @-> returning Ts_node.t)

  let ts_node_child_by_field_id =
    foreign "ts_node_child_by_field_id"
      (Ts_node.t @-> Ts_field_id.t @-> returning Ts_node.t)

  let ts_node_child_by_field_name =
    foreign "ts_node_child_by_field_name"
      (Ts_node.t @-> F.ptr (const char) @-> uint32_t @-> returning Ts_node.t)

  let ts_node_child_count =
    foreign "ts_node_child_count" (Ts_node.t @-> returning uint32_t)

  let ts_node_child_with_descendant =
    foreign "ts_node_child_with_descendant"
      (Ts_node.t @-> Ts_node.t @-> returning Ts_node.t)

  let ts_node_descendant_count =
    foreign "ts_node_descendant_count" (Ts_node.t @-> returning uint32_t)

  let ts_node_descendant_for_byte_range =
    foreign "ts_node_descendant_for_byte_range"
      (Ts_node.t @-> uint32_t @-> uint32_t @-> returning Ts_node.t)

  let ts_node_descendant_for_point_range =
    foreign "ts_node_descendant_for_point_range"
      (Ts_node.t @-> Ts_point.t @-> Ts_point.t @-> returning Ts_node.t)

  let ts_node_edit =
    foreign "ts_node_edit"
      (F.ptr Ts_node.t @-> F.ptr (const Ts_input_edit.t) @-> returning void)

  let ts_node_end_byte =
    foreign "ts_node_end_byte" (Ts_node.t @-> returning uint32_t)

  let ts_node_end_point =
    foreign "ts_node_end_point" (Ts_node.t @-> returning Ts_point.t)

  let ts_node_eq =
    foreign "ts_node_eq" (Ts_node.t @-> Ts_node.t @-> returning bool)

  let ts_node_field_name_for_child =
    foreign "ts_node_field_name_for_child"
      (Ts_node.t @-> uint32_t @-> returning (F.ptr (const char)))

  let ts_node_field_name_for_named_child =
    foreign "ts_node_field_name_for_named_child"
      (Ts_node.t @-> uint32_t @-> returning (F.ptr (const char)))

  let ts_node_first_child_for_byte =
    foreign "ts_node_first_child_for_byte"
      (Ts_node.t @-> uint32_t @-> returning Ts_node.t)

  let ts_node_first_named_child_for_byte =
    foreign "ts_node_first_named_child_for_byte"
      (Ts_node.t @-> uint32_t @-> returning Ts_node.t)

  let ts_node_grammar_symbol =
    foreign "ts_node_grammar_symbol" (Ts_node.t @-> returning Ts_symbol.t)

  let ts_node_grammar_type =
    foreign "ts_node_grammar_type" (Ts_node.t @-> returning (F.ptr (const char)))

  let ts_node_has_changes =
    foreign "ts_node_has_changes" (Ts_node.t @-> returning bool)

  let ts_node_has_error =
    foreign "ts_node_has_error" (Ts_node.t @-> returning bool)

  let ts_node_is_error =
    foreign "ts_node_is_error" (Ts_node.t @-> returning bool)

  let ts_node_is_extra =
    foreign "ts_node_is_extra" (Ts_node.t @-> returning bool)

  let ts_node_is_missing =
    foreign "ts_node_is_missing" (Ts_node.t @-> returning bool)

  let ts_node_is_named =
    foreign "ts_node_is_named" (Ts_node.t @-> returning bool)

  let ts_node_is_null = foreign "ts_node_is_null" (Ts_node.t @-> returning bool)

  let ts_node_language =
    foreign "ts_node_language"
      (Ts_node.t @-> returning (F.ptr (const Ts_language.t)))

  let ts_node_named_child =
    foreign "ts_node_named_child"
      (Ts_node.t @-> uint32_t @-> returning Ts_node.t)

  let ts_node_named_child_count =
    foreign "ts_node_named_child_count" (Ts_node.t @-> returning uint32_t)

  let ts_node_named_descendant_for_byte_range =
    foreign "ts_node_named_descendant_for_byte_range"
      (Ts_node.t @-> uint32_t @-> uint32_t @-> returning Ts_node.t)

  let ts_node_named_descendant_for_point_range =
    foreign "ts_node_named_descendant_for_point_range"
      (Ts_node.t @-> Ts_point.t @-> Ts_point.t @-> returning Ts_node.t)

  let ts_node_next_named_sibling =
    foreign "ts_node_next_named_sibling" (Ts_node.t @-> returning Ts_node.t)

  let ts_node_next_parse_state =
    foreign "ts_node_next_parse_state" (Ts_node.t @-> returning Ts_state_id.t)

  let ts_node_next_sibling =
    foreign "ts_node_next_sibling" (Ts_node.t @-> returning Ts_node.t)

  let ts_node_parent =
    foreign "ts_node_parent" (Ts_node.t @-> returning Ts_node.t)

  let ts_node_parse_state =
    foreign "ts_node_parse_state" (Ts_node.t @-> returning Ts_state_id.t)

  let ts_node_prev_named_sibling =
    foreign "ts_node_prev_named_sibling" (Ts_node.t @-> returning Ts_node.t)

  let ts_node_prev_sibling =
    foreign "ts_node_prev_sibling" (Ts_node.t @-> returning Ts_node.t)

  let ts_node_start_byte =
    foreign "ts_node_start_byte" (Ts_node.t @-> returning uint32_t)

  let ts_node_start_point =
    foreign "ts_node_start_point" (Ts_node.t @-> returning Ts_point.t)

  let ts_node_string =
    foreign "ts_node_string" (Ts_node.t @-> returning (F.ptr char))

  let ts_node_symbol =
    foreign "ts_node_symbol" (Ts_node.t @-> returning Ts_symbol.t)

  let ts_node_type =
    foreign "ts_node_type" (Ts_node.t @-> returning (F.ptr (const char)))

  let ts_parser_delete =
    foreign "ts_parser_delete" (F.ptr Ts_parser.t @-> returning void)

  let ts_parser_included_ranges =
    foreign "ts_parser_included_ranges"
      (F.ptr (const Ts_parser.t)
      @-> F.ptr uint32_t
      @-> returning (F.ptr (const Ts_range.t)))

  let ts_parser_language =
    foreign "ts_parser_language"
      (F.ptr (const Ts_parser.t) @-> returning (F.ptr (const Ts_language.t)))

  let ts_parser_logger =
    foreign "ts_parser_logger"
      (F.ptr (const Ts_parser.t) @-> returning Ts_logger.t)

  let ts_parser_new =
    foreign "ts_parser_new" (void @-> returning (F.ptr Ts_parser.t))

  let ts_parser_print_dot_graphs =
    foreign "ts_parser_print_dot_graphs"
      (F.ptr Ts_parser.t @-> int @-> returning void)

  let ts_parser_reset =
    foreign "ts_parser_reset" (F.ptr Ts_parser.t @-> returning void)

  let ts_parser_set_included_ranges =
    foreign "ts_parser_set_included_ranges"
      (F.ptr Ts_parser.t
      @-> F.ptr (const Ts_range.t)
      @-> uint32_t
      @-> returning bool)

  let ts_parser_set_language =
    foreign "ts_parser_set_language"
      (F.ptr Ts_parser.t @-> F.ptr (const Ts_language.t) @-> returning bool)

  let ts_parser_set_logger =
    foreign "ts_parser_set_logger"
      (F.ptr Ts_parser.t @-> Ts_logger.t @-> returning void)

  let ts_point_edit =
    foreign "ts_point_edit"
      (F.ptr Ts_point.t
      @-> F.ptr uint32_t
      @-> F.ptr (const Ts_input_edit.t)
      @-> returning void)

  let ts_query_capture_count =
    foreign "ts_query_capture_count"
      (F.ptr (const Ts_query.t) @-> returning uint32_t)

  let ts_query_capture_name_for_id =
    foreign "ts_query_capture_name_for_id"
      (F.ptr (const Ts_query.t)
      @-> uint32_t
      @-> F.ptr uint32_t
      @-> returning (F.ptr (const char)))

  let ts_query_capture_quantifier_for_id =
    foreign "ts_query_capture_quantifier_for_id"
      (F.ptr (const Ts_query.t)
      @-> uint32_t
      @-> uint32_t
      @-> returning Ts_quantifier.t)

  let ts_query_cursor_delete =
    foreign "ts_query_cursor_delete" (F.ptr Ts_query_cursor.t @-> returning void)

  let ts_query_cursor_did_exceed_match_limit =
    foreign "ts_query_cursor_did_exceed_match_limit"
      (F.ptr (const Ts_query_cursor.t) @-> returning bool)

  let ts_query_cursor_exec =
    foreign "ts_query_cursor_exec"
      (F.ptr Ts_query_cursor.t
      @-> F.ptr (const Ts_query.t)
      @-> Ts_node.t
      @-> returning void)

  let ts_query_cursor_exec_with_options =
    foreign "ts_query_cursor_exec_with_options"
      (F.ptr Ts_query_cursor.t
      @-> F.ptr (const Ts_query.t)
      @-> Ts_node.t
      @-> F.ptr (const Ts_query_cursor_options.t)
      @-> returning void)

  let ts_query_cursor_match_limit =
    foreign "ts_query_cursor_match_limit"
      (F.ptr (const Ts_query_cursor.t) @-> returning uint32_t)

  let ts_query_cursor_new =
    foreign "ts_query_cursor_new" (void @-> returning (F.ptr Ts_query_cursor.t))

  let ts_query_cursor_next_capture =
    foreign "ts_query_cursor_next_capture"
      (F.ptr Ts_query_cursor.t
      @-> F.ptr Ts_query_match.t
      @-> F.ptr uint32_t
      @-> returning bool)

  let ts_query_cursor_next_match =
    foreign "ts_query_cursor_next_match"
      (F.ptr Ts_query_cursor.t @-> F.ptr Ts_query_match.t @-> returning bool)

  let ts_query_cursor_remove_match =
    foreign "ts_query_cursor_remove_match"
      (F.ptr Ts_query_cursor.t @-> uint32_t @-> returning void)

  let ts_query_cursor_set_byte_range =
    foreign "ts_query_cursor_set_byte_range"
      (F.ptr Ts_query_cursor.t @-> uint32_t @-> uint32_t @-> returning bool)

  let ts_query_cursor_set_containing_byte_range =
    foreign "ts_query_cursor_set_containing_byte_range"
      (F.ptr Ts_query_cursor.t @-> uint32_t @-> uint32_t @-> returning bool)

  let ts_query_cursor_set_containing_point_range =
    foreign "ts_query_cursor_set_containing_point_range"
      (F.ptr Ts_query_cursor.t @-> Ts_point.t @-> Ts_point.t @-> returning bool)

  let ts_query_cursor_set_match_limit =
    foreign "ts_query_cursor_set_match_limit"
      (F.ptr Ts_query_cursor.t @-> uint32_t @-> returning void)

  let ts_query_cursor_set_max_start_depth =
    foreign "ts_query_cursor_set_max_start_depth"
      (F.ptr Ts_query_cursor.t @-> uint32_t @-> returning void)

  let ts_query_cursor_set_point_range =
    foreign "ts_query_cursor_set_point_range"
      (F.ptr Ts_query_cursor.t @-> Ts_point.t @-> Ts_point.t @-> returning bool)

  let ts_query_delete =
    foreign "ts_query_delete" (F.ptr Ts_query.t @-> returning void)

  let ts_query_disable_capture =
    foreign "ts_query_disable_capture"
      (F.ptr Ts_query.t @-> F.ptr (const char) @-> uint32_t @-> returning void)

  let ts_query_disable_pattern =
    foreign "ts_query_disable_pattern"
      (F.ptr Ts_query.t @-> uint32_t @-> returning void)

  let ts_query_end_byte_for_pattern =
    foreign "ts_query_end_byte_for_pattern"
      (F.ptr (const Ts_query.t) @-> uint32_t @-> returning uint32_t)

  let ts_query_is_pattern_guaranteed_at_step =
    foreign "ts_query_is_pattern_guaranteed_at_step"
      (F.ptr (const Ts_query.t) @-> uint32_t @-> returning bool)

  let ts_query_is_pattern_non_local =
    foreign "ts_query_is_pattern_non_local"
      (F.ptr (const Ts_query.t) @-> uint32_t @-> returning bool)

  let ts_query_is_pattern_rooted =
    foreign "ts_query_is_pattern_rooted"
      (F.ptr (const Ts_query.t) @-> uint32_t @-> returning bool)

  let ts_query_new =
    foreign "ts_query_new"
      (F.ptr (const Ts_language.t)
      @-> F.ptr (const char)
      @-> uint32_t
      @-> F.ptr uint32_t
      @-> F.ptr Ts_query_error.t
      @-> returning (F.ptr Ts_query.t))

  let ts_query_pattern_count =
    foreign "ts_query_pattern_count"
      (F.ptr (const Ts_query.t) @-> returning uint32_t)

  let ts_query_predicates_for_pattern =
    foreign "ts_query_predicates_for_pattern"
      (F.ptr (const Ts_query.t)
      @-> uint32_t
      @-> F.ptr uint32_t
      @-> returning (F.ptr (const Ts_query_predicate_step.t)))

  let ts_query_start_byte_for_pattern =
    foreign "ts_query_start_byte_for_pattern"
      (F.ptr (const Ts_query.t) @-> uint32_t @-> returning uint32_t)

  let ts_query_string_count =
    foreign "ts_query_string_count"
      (F.ptr (const Ts_query.t) @-> returning uint32_t)

  let ts_query_string_value_for_id =
    foreign "ts_query_string_value_for_id"
      (F.ptr (const Ts_query.t)
      @-> uint32_t
      @-> F.ptr uint32_t
      @-> returning (F.ptr (const char)))

  let ts_range_edit =
    foreign "ts_range_edit"
      (F.ptr Ts_range.t @-> F.ptr (const Ts_input_edit.t) @-> returning void)

  let ts_set_allocator =
    foreign "ts_set_allocator"
      (Function_pointer_1053.t
      @-> Function_pointer_1056.t
      @-> Function_pointer_1060.t
      @-> Function_pointer_1063.t
      @-> returning void)

  let ts_tree_copy =
    foreign "ts_tree_copy"
      (F.ptr (const Ts_tree.t) @-> returning (F.ptr Ts_tree.t))

  let ts_tree_cursor_copy =
    foreign "ts_tree_cursor_copy"
      (F.ptr (const Ts_tree_cursor.t) @-> returning Ts_tree_cursor.t)

  let ts_tree_cursor_current_depth =
    foreign "ts_tree_cursor_current_depth"
      (F.ptr (const Ts_tree_cursor.t) @-> returning uint32_t)

  let ts_tree_cursor_current_descendant_index =
    foreign "ts_tree_cursor_current_descendant_index"
      (F.ptr (const Ts_tree_cursor.t) @-> returning uint32_t)

  let ts_tree_cursor_current_field_id =
    foreign "ts_tree_cursor_current_field_id"
      (F.ptr (const Ts_tree_cursor.t) @-> returning Ts_field_id.t)

  let ts_tree_cursor_current_field_name =
    foreign "ts_tree_cursor_current_field_name"
      (F.ptr (const Ts_tree_cursor.t) @-> returning (F.ptr (const char)))

  let ts_tree_cursor_current_node =
    foreign "ts_tree_cursor_current_node"
      (F.ptr (const Ts_tree_cursor.t) @-> returning Ts_node.t)

  let ts_tree_cursor_delete =
    foreign "ts_tree_cursor_delete" (F.ptr Ts_tree_cursor.t @-> returning void)

  let ts_tree_cursor_goto_descendant =
    foreign "ts_tree_cursor_goto_descendant"
      (F.ptr Ts_tree_cursor.t @-> uint32_t @-> returning void)

  let ts_tree_cursor_goto_first_child =
    foreign "ts_tree_cursor_goto_first_child"
      (F.ptr Ts_tree_cursor.t @-> returning bool)

  let ts_tree_cursor_goto_first_child_for_byte =
    foreign "ts_tree_cursor_goto_first_child_for_byte"
      (F.ptr Ts_tree_cursor.t @-> uint32_t @-> returning int64_t)

  let ts_tree_cursor_goto_first_child_for_point =
    foreign "ts_tree_cursor_goto_first_child_for_point"
      (F.ptr Ts_tree_cursor.t @-> Ts_point.t @-> returning int64_t)

  let ts_tree_cursor_goto_last_child =
    foreign "ts_tree_cursor_goto_last_child"
      (F.ptr Ts_tree_cursor.t @-> returning bool)

  let ts_tree_cursor_goto_next_sibling =
    foreign "ts_tree_cursor_goto_next_sibling"
      (F.ptr Ts_tree_cursor.t @-> returning bool)

  let ts_tree_cursor_goto_parent =
    foreign "ts_tree_cursor_goto_parent"
      (F.ptr Ts_tree_cursor.t @-> returning bool)

  let ts_tree_cursor_goto_previous_sibling =
    foreign "ts_tree_cursor_goto_previous_sibling"
      (F.ptr Ts_tree_cursor.t @-> returning bool)

  let ts_tree_cursor_new =
    foreign "ts_tree_cursor_new" (Ts_node.t @-> returning Ts_tree_cursor.t)

  let ts_tree_cursor_reset =
    foreign "ts_tree_cursor_reset"
      (F.ptr Ts_tree_cursor.t @-> Ts_node.t @-> returning void)

  let ts_tree_cursor_reset_to =
    foreign "ts_tree_cursor_reset_to"
      (F.ptr Ts_tree_cursor.t
      @-> F.ptr (const Ts_tree_cursor.t)
      @-> returning void)

  let ts_tree_delete =
    foreign "ts_tree_delete" (F.ptr Ts_tree.t @-> returning void)

  let ts_tree_edit =
    foreign "ts_tree_edit"
      (F.ptr Ts_tree.t @-> F.ptr (const Ts_input_edit.t) @-> returning void)

  let ts_tree_get_changed_ranges =
    foreign "ts_tree_get_changed_ranges"
      (F.ptr (const Ts_tree.t)
      @-> F.ptr (const Ts_tree.t)
      @-> F.ptr uint32_t
      @-> returning (F.ptr Ts_range.t))

  let ts_tree_included_ranges =
    foreign "ts_tree_included_ranges"
      (F.ptr (const Ts_tree.t)
      @-> F.ptr uint32_t
      @-> returning (F.ptr Ts_range.t))

  let ts_tree_language =
    foreign "ts_tree_language"
      (F.ptr (const Ts_tree.t) @-> returning (F.ptr (const Ts_language.t)))

  let ts_tree_print_dot_graph =
    foreign "ts_tree_print_dot_graph"
      (F.ptr (const Ts_tree.t) @-> int @-> returning void)

  let ts_tree_root_node =
    foreign "ts_tree_root_node" (F.ptr (const Ts_tree.t) @-> returning Ts_node.t)

  let ts_tree_root_node_with_offset =
    foreign "ts_tree_root_node_with_offset"
      (F.ptr (const Ts_tree.t)
      @-> uint32_t
      @-> Ts_point.t
      @-> returning Ts_node.t)
end
