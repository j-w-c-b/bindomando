[@@@warning "-33"]

open Stubs
open Ctypes

module Types (F : Ctypes.TYPE) = struct
  open F

  (* Declarations of types *)
  module Type_declarations = struct
    (** @canonical treesitter_sys.Types.Struct_ts_language *)
    module Struct_ts_language = struct
      type t

      let t : t structure typ = structure {|TSLanguage|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_parser *)
    module Struct_ts_parser = struct
      type t

      let t : t structure typ = structure {|TSParser|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_tree *)
    module Struct_ts_tree = struct
      type t

      let t : t structure typ = structure {|TSTree|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_query *)
    module Struct_ts_query = struct
      type t

      let t : t structure typ = structure {|TSQuery|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_query_cursor *)
    module Struct_ts_query_cursor = struct
      type t

      let t : t structure typ = structure {|TSQueryCursor|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_lookahead_iterator *)
    module Struct_ts_lookahead_iterator = struct
      type t

      let t : t structure typ = structure {|TSLookaheadIterator|}
    end

    (** @canonical treesitter_sys.Types.Enum_ts_input_encoding *)
    module Enum_ts_input_encoding = struct
      module Variants = struct
        type t =
          | Ts_input_encoding_utf8
          | Ts_input_encoding_utf16_le
          | Ts_input_encoding_utf16_be
          | Ts_input_encoding_custom
      end

      module Enumerations = struct
        let ts_input_encoding_utf8 : int64 const =
          constant {|TSInputEncodingUTF8|} int64_t

        let ts_input_encoding_utf16_le : int64 const =
          constant {|TSInputEncodingUTF16LE|} int64_t

        let ts_input_encoding_utf16_be : int64 const =
          constant {|TSInputEncodingUTF16BE|} int64_t

        let ts_input_encoding_custom : int64 const =
          constant {|TSInputEncodingCustom|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Ts_input_encoding_utf8, Enumerations.ts_input_encoding_utf8);
          ( Variants.Ts_input_encoding_utf16_le,
            Enumerations.ts_input_encoding_utf16_le );
          ( Variants.Ts_input_encoding_utf16_be,
            Enumerations.ts_input_encoding_utf16_be );
          ( Variants.Ts_input_encoding_custom,
            Enumerations.ts_input_encoding_custom );
        ]

      let t : t typ = enum {|TSInputEncoding|} enumerations
    end

    (** @canonical treesitter_sys.Types.Enum_ts_symbol_type *)
    module Enum_ts_symbol_type = struct
      module Variants = struct
        type t =
          | Ts_symbol_type_regular
          | Ts_symbol_type_anonymous
          | Ts_symbol_type_supertype
          | Ts_symbol_type_auxiliary
      end

      module Enumerations = struct
        let ts_symbol_type_regular : int64 const =
          constant {|TSSymbolTypeRegular|} int64_t

        let ts_symbol_type_anonymous : int64 const =
          constant {|TSSymbolTypeAnonymous|} int64_t

        let ts_symbol_type_supertype : int64 const =
          constant {|TSSymbolTypeSupertype|} int64_t

        let ts_symbol_type_auxiliary : int64 const =
          constant {|TSSymbolTypeAuxiliary|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Ts_symbol_type_regular, Enumerations.ts_symbol_type_regular);
          ( Variants.Ts_symbol_type_anonymous,
            Enumerations.ts_symbol_type_anonymous );
          ( Variants.Ts_symbol_type_supertype,
            Enumerations.ts_symbol_type_supertype );
          ( Variants.Ts_symbol_type_auxiliary,
            Enumerations.ts_symbol_type_auxiliary );
        ]

      let t : t typ = enum {|TSSymbolType|} enumerations
    end

    (** @canonical treesitter_sys.Types.Struct_ts_point *)
    module Struct_ts_point = struct
      type t

      let t : t structure typ = structure {|TSPoint|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_range *)
    module Struct_ts_range = struct
      type t

      let t : t structure typ = structure {|TSRange|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_input *)
    module Struct_ts_input = struct
      type t

      let t : t structure typ = structure {|TSInput|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_parse_state *)
    module Struct_ts_parse_state = struct
      type t

      let t : t structure typ = structure {|TSParseState|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_parse_options *)
    module Struct_ts_parse_options = struct
      type t

      let t : t structure typ = structure {|TSParseOptions|}
    end

    (** @canonical treesitter_sys.Types.Enum_ts_log_type *)
    module Enum_ts_log_type = struct
      module Variants = struct
        type t =
          | Ts_log_type_parse
          | Ts_log_type_lex
      end

      module Enumerations = struct
        let ts_log_type_parse : int64 const =
          constant {|TSLogTypeParse|} int64_t

        let ts_log_type_lex : int64 const = constant {|TSLogTypeLex|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Ts_log_type_parse, Enumerations.ts_log_type_parse);
          (Variants.Ts_log_type_lex, Enumerations.ts_log_type_lex);
        ]

      let t : t typ = enum {|TSLogType|} enumerations
    end

    (** @canonical treesitter_sys.Types.Struct_ts_logger *)
    module Struct_ts_logger = struct
      type t

      let t : t structure typ = structure {|TSLogger|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_input_edit *)
    module Struct_ts_input_edit = struct
      type t

      let t : t structure typ = structure {|TSInputEdit|}
    end

    (** @canonical treesitter_sys.Types.Ts_state_id *)
    module Ts_state_id = struct
      type t = Unsigned.uint16

      let t : t typ = uint16_t
    end

    (** @canonical treesitter_sys.Types.Ts_symbol *)
    module Ts_symbol = struct
      type t = Unsigned.uint16

      let t : t typ = uint16_t
    end

    (** @canonical treesitter_sys.Types.Ts_field_id *)
    module Ts_field_id = struct
      type t = Unsigned.uint16

      let t : t typ = uint16_t
    end

    (** @canonical treesitter_sys.Types.Struct_ts_node *)
    module Struct_ts_node = struct
      type t

      let t : t structure typ = structure {|TSNode|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_tree_cursor *)
    module Struct_ts_tree_cursor = struct
      type t

      let t : t structure typ = structure {|TSTreeCursor|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_query_capture *)
    module Struct_ts_query_capture = struct
      type t

      let t : t structure typ = structure {|TSQueryCapture|}
    end

    (** @canonical treesitter_sys.Types.Enum_ts_quantifier *)
    module Enum_ts_quantifier = struct
      module Variants = struct
        type t =
          | Ts_quantifier_zero
          | Ts_quantifier_zero_or_one
          | Ts_quantifier_zero_or_more
          | Ts_quantifier_one
          | Ts_quantifier_one_or_more
      end

      module Enumerations = struct
        let ts_quantifier_zero : int64 const =
          constant {|TSQuantifierZero|} int64_t

        let ts_quantifier_zero_or_one : int64 const =
          constant {|TSQuantifierZeroOrOne|} int64_t

        let ts_quantifier_zero_or_more : int64 const =
          constant {|TSQuantifierZeroOrMore|} int64_t

        let ts_quantifier_one : int64 const =
          constant {|TSQuantifierOne|} int64_t

        let ts_quantifier_one_or_more : int64 const =
          constant {|TSQuantifierOneOrMore|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Ts_quantifier_zero, Enumerations.ts_quantifier_zero);
          ( Variants.Ts_quantifier_zero_or_one,
            Enumerations.ts_quantifier_zero_or_one );
          ( Variants.Ts_quantifier_zero_or_more,
            Enumerations.ts_quantifier_zero_or_more );
          (Variants.Ts_quantifier_one, Enumerations.ts_quantifier_one);
          ( Variants.Ts_quantifier_one_or_more,
            Enumerations.ts_quantifier_one_or_more );
        ]

      let t : t typ = enum {|TSQuantifier|} enumerations
    end

    (** @canonical treesitter_sys.Types.Struct_ts_query_match *)
    module Struct_ts_query_match = struct
      type t

      let t : t structure typ = structure {|TSQueryMatch|}
    end

    (** @canonical treesitter_sys.Types.Enum_ts_query_predicate_step_type *)
    module Enum_ts_query_predicate_step_type = struct
      module Variants = struct
        type t =
          | Ts_query_predicate_step_type_done
          | Ts_query_predicate_step_type_capture
          | Ts_query_predicate_step_type_string
      end

      module Enumerations = struct
        let ts_query_predicate_step_type_done : int64 const =
          constant {|TSQueryPredicateStepTypeDone|} int64_t

        let ts_query_predicate_step_type_capture : int64 const =
          constant {|TSQueryPredicateStepTypeCapture|} int64_t

        let ts_query_predicate_step_type_string : int64 const =
          constant {|TSQueryPredicateStepTypeString|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          ( Variants.Ts_query_predicate_step_type_done,
            Enumerations.ts_query_predicate_step_type_done );
          ( Variants.Ts_query_predicate_step_type_capture,
            Enumerations.ts_query_predicate_step_type_capture );
          ( Variants.Ts_query_predicate_step_type_string,
            Enumerations.ts_query_predicate_step_type_string );
        ]

      let t : t typ = enum {|TSQueryPredicateStepType|} enumerations
    end

    (** @canonical treesitter_sys.Types.Struct_ts_query_predicate_step *)
    module Struct_ts_query_predicate_step = struct
      type t

      let t : t structure typ = structure {|TSQueryPredicateStep|}
    end

    (** @canonical treesitter_sys.Types.Enum_ts_query_error *)
    module Enum_ts_query_error = struct
      module Variants = struct
        type t =
          | Ts_query_error_none
          | Ts_query_error_syntax
          | Ts_query_error_node_type
          | Ts_query_error_field
          | Ts_query_error_capture
          | Ts_query_error_structure
          | Ts_query_error_language
      end

      module Enumerations = struct
        let ts_query_error_none : int64 const =
          constant {|TSQueryErrorNone|} int64_t

        let ts_query_error_syntax : int64 const =
          constant {|TSQueryErrorSyntax|} int64_t

        let ts_query_error_node_type : int64 const =
          constant {|TSQueryErrorNodeType|} int64_t

        let ts_query_error_field : int64 const =
          constant {|TSQueryErrorField|} int64_t

        let ts_query_error_capture : int64 const =
          constant {|TSQueryErrorCapture|} int64_t

        let ts_query_error_structure : int64 const =
          constant {|TSQueryErrorStructure|} int64_t

        let ts_query_error_language : int64 const =
          constant {|TSQueryErrorLanguage|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Ts_query_error_none, Enumerations.ts_query_error_none);
          (Variants.Ts_query_error_syntax, Enumerations.ts_query_error_syntax);
          ( Variants.Ts_query_error_node_type,
            Enumerations.ts_query_error_node_type );
          (Variants.Ts_query_error_field, Enumerations.ts_query_error_field);
          (Variants.Ts_query_error_capture, Enumerations.ts_query_error_capture);
          ( Variants.Ts_query_error_structure,
            Enumerations.ts_query_error_structure );
          ( Variants.Ts_query_error_language,
            Enumerations.ts_query_error_language );
        ]

      let t : t typ = enum {|TSQueryError|} enumerations
    end

    (** @canonical treesitter_sys.Types.Struct_ts_query_cursor_state *)
    module Struct_ts_query_cursor_state = struct
      type t

      let t : t structure typ = structure {|TSQueryCursorState|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_query_cursor_options *)
    module Struct_ts_query_cursor_options = struct
      type t

      let t : t structure typ = structure {|TSQueryCursorOptions|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_language_metadata *)
    module Struct_ts_language_metadata = struct
      type t

      let t : t structure typ = structure {|TSLanguageMetadata|}
    end

    (** @canonical treesitter_sys.Types.Struct_wasm_engine_t *)
    module Struct_wasm_engine_t = struct
      type t

      let t : t structure typ = structure {|wasm_engine_t|}
    end

    (** @canonical treesitter_sys.Types.Struct_ts_wasm_store *)
    module Struct_ts_wasm_store = struct
      type t

      let t : t structure typ = structure {|TSWasmStore|}
    end

    (** @canonical treesitter_sys.Types.Ts_language *)
    module Ts_language = struct
      type t = Struct_ts_language.t structure

      let t : t typ = Struct_ts_language.t
    end

    (** @canonical treesitter_sys.Types.Ts_parser *)
    module Ts_parser = struct
      type t = Struct_ts_parser.t structure

      let t : t typ = Struct_ts_parser.t
    end

    (** @canonical treesitter_sys.Types.Ts_tree *)
    module Ts_tree = struct
      type t = Struct_ts_tree.t structure

      let t : t typ = Struct_ts_tree.t
    end

    (** @canonical treesitter_sys.Types.Ts_query *)
    module Ts_query = struct
      type t = Struct_ts_query.t structure

      let t : t typ = Struct_ts_query.t
    end

    (** @canonical treesitter_sys.Types.Ts_query_cursor *)
    module Ts_query_cursor = struct
      type t = Struct_ts_query_cursor.t structure

      let t : t typ = Struct_ts_query_cursor.t
    end

    (** @canonical treesitter_sys.Types.Ts_lookahead_iterator *)
    module Ts_lookahead_iterator = struct
      type t = Struct_ts_lookahead_iterator.t structure

      let t : t typ = Struct_ts_lookahead_iterator.t
    end

    (** @canonical treesitter_sys.Types.Ts_input_encoding *)
    module Ts_input_encoding = struct
      type t = Enum_ts_input_encoding.t

      let t : t typ = Enum_ts_input_encoding.t
    end

    (** @canonical treesitter_sys.Types.Ts_symbol_type *)
    module Ts_symbol_type = struct
      type t = Enum_ts_symbol_type.t

      let t : t typ = Enum_ts_symbol_type.t
    end

    (** @canonical treesitter_sys.Types.Ts_point *)
    module Ts_point = struct
      type t = Struct_ts_point.t structure

      let t : t typ = Struct_ts_point.t
    end

    (** @canonical treesitter_sys.Types.Ts_range *)
    module Ts_range = struct
      type t = Struct_ts_range.t structure

      let t : t typ = Struct_ts_range.t
    end

    (** @canonical treesitter_sys.Types.Ts_input *)
    module Ts_input = struct
      type t = Struct_ts_input.t structure

      let t : t typ = Struct_ts_input.t
    end

    (** @canonical treesitter_sys.Types.Ts_parse_state *)
    module Ts_parse_state = struct
      type t = Struct_ts_parse_state.t structure

      let t : t typ = Struct_ts_parse_state.t
    end

    (** @canonical treesitter_sys.Types.Ts_parse_options *)
    module Ts_parse_options = struct
      type t = Struct_ts_parse_options.t structure

      let t : t typ = Struct_ts_parse_options.t
    end

    (** @canonical treesitter_sys.Types.Ts_log_type *)
    module Ts_log_type = struct
      type t = Enum_ts_log_type.t

      let t : t typ = Enum_ts_log_type.t
    end

    (** @canonical treesitter_sys.Types.Ts_logger *)
    module Ts_logger = struct
      type t = Struct_ts_logger.t structure

      let t : t typ = Struct_ts_logger.t
    end

    (** A summary of a change to a text document.

        The [start_byte] and [start_point] values must be less than or equal to
        the [old_end_byte] and [old_end_point] values, respectively. Passing an
        edit that violates these invariants may produce nonsensical results.

        @canonical treesitter_sys.Types.Ts_input_edit *)
    module Ts_input_edit = struct
      type t = Struct_ts_input_edit.t structure

      let t : t typ = Struct_ts_input_edit.t
    end

    (** @canonical treesitter_sys.Types.Ts_node *)
    module Ts_node = struct
      type t = Struct_ts_node.t structure

      let t : t typ = Struct_ts_node.t
    end

    (** @canonical treesitter_sys.Types.Ts_tree_cursor *)
    module Ts_tree_cursor = struct
      type t = Struct_ts_tree_cursor.t structure

      let t : t typ = Struct_ts_tree_cursor.t
    end

    (** @canonical treesitter_sys.Types.Ts_query_capture *)
    module Ts_query_capture = struct
      type t = Struct_ts_query_capture.t structure

      let t : t typ = Struct_ts_query_capture.t
    end

    (** @canonical treesitter_sys.Types.Ts_quantifier *)
    module Ts_quantifier = struct
      type t = Enum_ts_quantifier.t

      let t : t typ = Enum_ts_quantifier.t
    end

    (** @canonical treesitter_sys.Types.Ts_query_match *)
    module Ts_query_match = struct
      type t = Struct_ts_query_match.t structure

      let t : t typ = Struct_ts_query_match.t
    end

    (** @canonical treesitter_sys.Types.Ts_query_predicate_step_type *)
    module Ts_query_predicate_step_type = struct
      type t = Enum_ts_query_predicate_step_type.t

      let t : t typ = Enum_ts_query_predicate_step_type.t
    end

    (** @canonical treesitter_sys.Types.Ts_query_predicate_step *)
    module Ts_query_predicate_step = struct
      type t = Struct_ts_query_predicate_step.t structure

      let t : t typ = Struct_ts_query_predicate_step.t
    end

    (** @canonical treesitter_sys.Types.Ts_query_error *)
    module Ts_query_error = struct
      type t = Enum_ts_query_error.t

      let t : t typ = Enum_ts_query_error.t
    end

    (** @canonical treesitter_sys.Types.Ts_query_cursor_state *)
    module Ts_query_cursor_state = struct
      type t = Struct_ts_query_cursor_state.t structure

      let t : t typ = Struct_ts_query_cursor_state.t
    end

    (** @canonical treesitter_sys.Types.Ts_query_cursor_options *)
    module Ts_query_cursor_options = struct
      type t = Struct_ts_query_cursor_options.t structure

      let t : t typ = Struct_ts_query_cursor_options.t
    end

    (** The metadata associated with a language.

        Currently, this metadata can be used to check the
        {{:https://semver.org/}Semantic Version} of the language. This version
        information should be used to signal if a given parser might be
        incompatible with existing queries when upgrading between major
        versions, or minor versions if it's in zerover.

        @canonical treesitter_sys.Types.Ts_language_metadata *)
    module Ts_language_metadata = struct
      type t = Struct_ts_language_metadata.t structure

      let t : t typ = Struct_ts_language_metadata.t
    end

    (** @canonical treesitter_sys.Types.Ts_wasm_engine *)
    module Ts_wasm_engine = struct
      type t = Struct_wasm_engine_t.t structure

      let t : t typ = Struct_wasm_engine_t.t
    end

    (** @canonical treesitter_sys.Types.Ts_wasm_store *)
    module Ts_wasm_store = struct
      type t = Struct_ts_wasm_store.t structure

      let t : t typ = Struct_ts_wasm_store.t
    end

    (** @canonical treesitter_sys.Types.Function_pointer_1063 *)
    module Function_pointer_1063 = struct
      type f = unit ptr -> unit
      type t = f static_funptr

      let f : f fn = F.ptr void @-> returning void
      let t : t typ = F.static_funptr f
    end

    (** @canonical treesitter_sys.Types.Function_pointer_1053 *)
    module Function_pointer_1053 = struct
      type f = Unsigned.size_t -> unit ptr
      type t = f static_funptr

      let f : f fn = size_t @-> returning (F.ptr void)
      let t : t typ = F.static_funptr f
    end

    (** @canonical treesitter_sys.Types.Function_pointer_1056 *)
    module Function_pointer_1056 = struct
      type f = Unsigned.size_t -> Unsigned.size_t -> unit ptr
      type t = f static_funptr

      let f : f fn = size_t @-> size_t @-> returning (F.ptr void)
      let t : t typ = F.static_funptr f
    end

    (** @canonical treesitter_sys.Types.Function_pointer_1060 *)
    module Function_pointer_1060 = struct
      type f = unit ptr -> Unsigned.size_t -> unit ptr
      type t = f static_funptr

      let f : f fn = F.ptr void @-> size_t @-> returning (F.ptr void)
      let t : t typ = F.static_funptr f
    end

    (** @canonical treesitter_sys.Types.Ts_decode_function *)
    module Ts_decode_function = struct
      type f =
        Unsigned.uint8 ptr -> Unsigned.uint32 -> int32 ptr -> Unsigned.uint32

      type t = f static_funptr

      let f : f fn =
        F.ptr (const uint8_t)
        @-> uint32_t
        @-> F.ptr int32_t
        @-> returning uint32_t

      let t : t typ = F.static_funptr f
    end

    (** @canonical treesitter_sys.Types.Decode_function *)
    module Decode_function = struct
      type t = Ts_decode_function.t

      let t : t typ = Ts_decode_function.t
    end
  end

  open Type_declarations

  (* Definitions of types *)

  module Struct_ts_language = struct
    (* model Struct 646 *)
    type t = Struct_ts_language.t

    let t : t structure typ = Struct_ts_language.t

    module Ts_language = struct
      type t = Ts_language.t

      let t = Ts_language.t
    end

    module Field_types = struct end
  end

  module Ts_language = Struct_ts_language.Ts_language

  module Struct_ts_parser = struct
    (* model Struct 648 *)
    type t = Struct_ts_parser.t

    let t : t structure typ = Struct_ts_parser.t

    module Ts_parser = struct
      type t = Ts_parser.t

      let t = Ts_parser.t
    end

    module Field_types = struct end
  end

  module Ts_parser = Struct_ts_parser.Ts_parser

  module Struct_ts_tree = struct
    (* model Struct 650 *)
    type t = Struct_ts_tree.t

    let t : t structure typ = Struct_ts_tree.t

    module Ts_tree = struct
      type t = Ts_tree.t

      let t = Ts_tree.t
    end

    module Field_types = struct end
  end

  module Ts_tree = Struct_ts_tree.Ts_tree

  module Struct_ts_query = struct
    (* model Struct 652 *)
    type t = Struct_ts_query.t

    let t : t structure typ = Struct_ts_query.t

    module Ts_query = struct
      type t = Ts_query.t

      let t = Ts_query.t
    end

    module Field_types = struct end
  end

  module Ts_query = Struct_ts_query.Ts_query

  module Struct_ts_query_cursor = struct
    (* model Struct 654 *)
    type t = Struct_ts_query_cursor.t

    let t : t structure typ = Struct_ts_query_cursor.t

    module Ts_query_cursor = struct
      type t = Ts_query_cursor.t

      let t = Ts_query_cursor.t
    end

    module Field_types = struct end
  end

  module Ts_query_cursor = Struct_ts_query_cursor.Ts_query_cursor

  module Struct_ts_lookahead_iterator = struct
    (* model Struct 656 *)
    type t = Struct_ts_lookahead_iterator.t

    let t : t structure typ = Struct_ts_lookahead_iterator.t

    module Ts_lookahead_iterator = struct
      type t = Ts_lookahead_iterator.t

      let t = Ts_lookahead_iterator.t
    end

    module Field_types = struct end
  end

  module Ts_lookahead_iterator =
    Struct_ts_lookahead_iterator.Ts_lookahead_iterator

  (* Enum *)
  module Enum_ts_input_encoding = struct
    include Enum_ts_input_encoding
    (** @inline *)
  end

  (* Enum *)
  module Enum_ts_symbol_type = struct
    include Enum_ts_symbol_type
    (** @inline *)
  end

  module Struct_ts_point = struct
    (* model Struct 668 *)
    type t = Struct_ts_point.t

    let t : t structure typ = Struct_ts_point.t

    module Ts_point = struct
      type t = Ts_point.t

      let t = Ts_point.t
    end

    module Field_types = struct end

    module Fields = struct
      let row = F.field t "row" uint32_t
      let column = F.field t "column" uint32_t
    end

    let () = seal t
  end

  module Ts_point = Struct_ts_point.Ts_point

  module Struct_ts_range = struct
    (* model Struct 670 *)
    type t = Struct_ts_range.t

    let t : t structure typ = Struct_ts_range.t

    module Ts_range = struct
      type t = Ts_range.t

      let t = Ts_range.t
    end

    module Field_types = struct end

    module Fields = struct
      let start_point = F.field t "start_point" Ts_point.t
      let end_point = F.field t "end_point" Ts_point.t
      let start_byte = F.field t "start_byte" uint32_t
      let end_byte = F.field t "end_byte" uint32_t
    end

    let () = seal t
  end

  module Ts_range = Struct_ts_range.Ts_range

  module Struct_ts_input = struct
    (* model Struct 672 *)
    type t = Struct_ts_input.t

    let t : t structure typ = Struct_ts_input.t

    module Ts_input = struct
      type t = Ts_input.t

      let t = Ts_input.t
    end

    module Field_types = struct
      module Read = struct
        type f =
          unit ptr ->
          Unsigned.uint32 ->
          Ts_point.t ->
          Unsigned.uint32 ptr ->
          char ptr

        let f : f fn =
          F.ptr void
          @-> uint32_t
          @-> Ts_point.t
          @-> F.ptr uint32_t
          @-> returning (F.ptr (const char))

        type t = f Ctypes.static_funptr

        let t : t typ = F.static_funptr f
      end
    end

    module Fields = struct
      let payload = F.field t "payload" (F.ptr void)
      let read = F.field t "read" Field_types.Read.t
      let encoding = F.field t "encoding" Ts_input_encoding.t
      let decode = F.field t "decode" Ts_decode_function.t
    end

    let () = seal t
  end

  module Ts_input = Struct_ts_input.Ts_input

  module Struct_ts_parse_state = struct
    (* model Struct 680 *)
    type t = Struct_ts_parse_state.t

    let t : t structure typ = Struct_ts_parse_state.t

    module Ts_parse_state = struct
      type t = Ts_parse_state.t

      let t = Ts_parse_state.t
    end

    module Field_types = struct end

    module Fields = struct
      let payload = F.field t "payload" (F.ptr void)
      let current_byte_offset = F.field t "current_byte_offset" uint32_t
      let has_error = F.field t "has_error" bool
    end

    let () = seal t
  end

  module Ts_parse_state = Struct_ts_parse_state.Ts_parse_state

  module Struct_ts_parse_options = struct
    (* model Struct 684 *)
    type t = Struct_ts_parse_options.t

    let t : t structure typ = Struct_ts_parse_options.t

    module Ts_parse_options = struct
      type t = Ts_parse_options.t

      let t = Ts_parse_options.t
    end

    module Field_types = struct
      module Progress_callback = struct
        type f = Ts_parse_state.t ptr -> bool

        let f : f fn = F.ptr Ts_parse_state.t @-> returning bool

        type t = f Ctypes.static_funptr

        let t : t typ = F.static_funptr f
      end
    end

    module Fields = struct
      let payload = F.field t "payload" (F.ptr void)

      let progress_callback =
        F.field t "progress_callback" Field_types.Progress_callback.t
    end

    let () = seal t
  end

  module Ts_parse_options = Struct_ts_parse_options.Ts_parse_options

  (* Enum *)
  module Enum_ts_log_type = struct
    include Enum_ts_log_type
    (** @inline *)
  end

  module Struct_ts_logger = struct
    (* model Struct 692 *)
    type t = Struct_ts_logger.t

    let t : t structure typ = Struct_ts_logger.t

    module Ts_logger = struct
      type t = Ts_logger.t

      let t = Ts_logger.t
    end

    module Field_types = struct
      module Log = struct
        type f = unit ptr -> Ts_log_type.t -> char ptr -> unit

        let f : f fn =
          F.ptr void @-> Ts_log_type.t @-> F.ptr (const char) @-> returning void

        type t = f Ctypes.static_funptr

        let t : t typ = F.static_funptr f
      end
    end

    module Fields = struct
      let payload = F.field t "payload" (F.ptr void)
      let log = F.field t "log" Field_types.Log.t
    end

    let () = seal t
  end

  module Ts_logger = Struct_ts_logger.Ts_logger

  module Struct_ts_input_edit = struct
    (* model Struct 699 *)
    type t = Struct_ts_input_edit.t

    let t : t structure typ = Struct_ts_input_edit.t

    module Ts_input_edit = struct
      type t = Ts_input_edit.t

      let t = Ts_input_edit.t
    end

    module Field_types = struct end

    module Fields = struct
      let start_byte = F.field t "start_byte" uint32_t
      let old_end_byte = F.field t "old_end_byte" uint32_t
      let new_end_byte = F.field t "new_end_byte" uint32_t
      let start_point = F.field t "start_point" Ts_point.t
      let old_end_point = F.field t "old_end_point" Ts_point.t
      let new_end_point = F.field t "new_end_point" Ts_point.t
    end

    let () = seal t
  end

  module Ts_input_edit = Struct_ts_input_edit.Ts_input_edit

  module Ts_state_id = struct
    (* model Typedef 643 *)
    type t = Unsigned.uint16

    let t : t typ = uint16_t
  end

  module Ts_symbol = struct
    (* model Typedef 644 *)
    type t = Unsigned.uint16

    let t : t typ = uint16_t
  end

  module Ts_field_id = struct
    (* model Typedef 645 *)
    type t = Unsigned.uint16

    let t : t typ = uint16_t
  end

  module Struct_ts_node = struct
    (* model Struct 701 *)
    type t = Struct_ts_node.t

    let t : t structure typ = Struct_ts_node.t

    module Ts_node = struct
      type t = Ts_node.t

      let t = Ts_node.t
    end

    module Field_types = struct end

    module Fields = struct
      let context = F.field t "context" (array 4 uint32_t)
      let id = F.field t "id" (F.ptr (const void))
      let tree = F.field t "tree" (F.ptr (const Ts_tree.t))
    end

    let () = seal t
  end

  module Ts_node = Struct_ts_node.Ts_node

  module Struct_ts_tree_cursor = struct
    (* model Struct 706 *)
    type t = Struct_ts_tree_cursor.t

    let t : t structure typ = Struct_ts_tree_cursor.t

    module Ts_tree_cursor = struct
      type t = Ts_tree_cursor.t

      let t = Ts_tree_cursor.t
    end

    module Field_types = struct end

    module Fields = struct
      let tree = F.field t "tree" (F.ptr (const void))
      let id = F.field t "id" (F.ptr (const void))
      let context = F.field t "context" (array 3 uint32_t)
    end

    let () = seal t
  end

  module Ts_tree_cursor = Struct_ts_tree_cursor.Ts_tree_cursor

  module Struct_ts_query_capture = struct
    (* model Struct 711 *)
    type t = Struct_ts_query_capture.t

    let t : t structure typ = Struct_ts_query_capture.t

    module Ts_query_capture = struct
      type t = Ts_query_capture.t

      let t = Ts_query_capture.t
    end

    module Field_types = struct end

    module Fields = struct
      let node = F.field t "node" Ts_node.t
      let index = F.field t "index" uint32_t
    end

    let () = seal t
  end

  module Ts_query_capture = Struct_ts_query_capture.Ts_query_capture

  (* Enum *)
  module Enum_ts_quantifier = struct
    include Enum_ts_quantifier
    (** @inline *)
  end

  module Struct_ts_query_match = struct
    (* model Struct 715 *)
    type t = Struct_ts_query_match.t

    let t : t structure typ = Struct_ts_query_match.t

    module Ts_query_match = struct
      type t = Ts_query_match.t

      let t = Ts_query_match.t
    end

    module Field_types = struct end

    module Fields = struct
      let id = F.field t "id" uint32_t
      let pattern_index = F.field t "pattern_index" uint16_t
      let capture_count = F.field t "capture_count" uint16_t
      let captures = F.field t "captures" (F.ptr (const Ts_query_capture.t))
    end

    let () = seal t
  end

  module Ts_query_match = Struct_ts_query_match.Ts_query_match

  (* Enum *)
  module Enum_ts_query_predicate_step_type = struct
    include Enum_ts_query_predicate_step_type
    (** @inline *)
  end

  module Struct_ts_query_predicate_step = struct
    (* model Struct 720 *)
    type t = Struct_ts_query_predicate_step.t

    let t : t structure typ = Struct_ts_query_predicate_step.t

    module Ts_query_predicate_step = struct
      type t = Ts_query_predicate_step.t

      let t = Ts_query_predicate_step.t
    end

    module Field_types = struct end

    module Fields = struct
      let type_ = F.field t "type" Ts_query_predicate_step_type.t
      let value_id = F.field t "value_id" uint32_t
    end

    let () = seal t
  end

  module Ts_query_predicate_step =
    Struct_ts_query_predicate_step.Ts_query_predicate_step

  (* Enum *)
  module Enum_ts_query_error = struct
    include Enum_ts_query_error
    (** @inline *)
  end

  module Struct_ts_query_cursor_state = struct
    (* model Struct 724 *)
    type t = Struct_ts_query_cursor_state.t

    let t : t structure typ = Struct_ts_query_cursor_state.t

    module Ts_query_cursor_state = struct
      type t = Ts_query_cursor_state.t

      let t = Ts_query_cursor_state.t
    end

    module Field_types = struct end

    module Fields = struct
      let payload = F.field t "payload" (F.ptr void)
      let current_byte_offset = F.field t "current_byte_offset" uint32_t
    end

    let () = seal t
  end

  module Ts_query_cursor_state =
    Struct_ts_query_cursor_state.Ts_query_cursor_state

  module Struct_ts_query_cursor_options = struct
    (* model Struct 727 *)
    type t = Struct_ts_query_cursor_options.t

    let t : t structure typ = Struct_ts_query_cursor_options.t

    module Ts_query_cursor_options = struct
      type t = Ts_query_cursor_options.t

      let t = Ts_query_cursor_options.t
    end

    module Field_types = struct
      module Progress_callback = struct
        type f = Ts_query_cursor_state.t ptr -> bool

        let f : f fn = F.ptr Ts_query_cursor_state.t @-> returning bool

        type t = f Ctypes.static_funptr

        let t : t typ = F.static_funptr f
      end
    end

    module Fields = struct
      let payload = F.field t "payload" (F.ptr void)

      let progress_callback =
        F.field t "progress_callback" Field_types.Progress_callback.t
    end

    let () = seal t
  end

  module Ts_query_cursor_options =
    Struct_ts_query_cursor_options.Ts_query_cursor_options

  module Struct_ts_language_metadata = struct
    (* model Struct 733 *)
    type t = Struct_ts_language_metadata.t

    let t : t structure typ = Struct_ts_language_metadata.t

    module Ts_language_metadata = struct
      type t = Ts_language_metadata.t

      let t = Ts_language_metadata.t
    end

    module Field_types = struct end

    module Fields = struct
      let major_version = F.field t "major_version" uint8_t
      let minor_version = F.field t "minor_version" uint8_t
      let patch_version = F.field t "patch_version" uint8_t
    end

    let () = seal t
  end

  module Ts_language_metadata = Struct_ts_language_metadata.Ts_language_metadata

  module Struct_wasm_engine_t = struct
    (* model Struct 1020 *)
    type t = Struct_wasm_engine_t.t

    let t : t structure typ = Struct_wasm_engine_t.t

    module Ts_wasm_engine = struct
      type t = Ts_wasm_engine.t

      let t = Ts_wasm_engine.t
    end

    module Field_types = struct end
  end

  module Ts_wasm_engine = Struct_wasm_engine_t.Ts_wasm_engine

  module Struct_ts_wasm_store = struct
    (* model Struct 1022 *)
    type t = Struct_ts_wasm_store.t

    let t : t structure typ = Struct_ts_wasm_store.t

    module Ts_wasm_store = struct
      type t = Ts_wasm_store.t

      let t = Ts_wasm_store.t
    end

    module Field_types = struct end
  end

  module Ts_wasm_store = Struct_ts_wasm_store.Ts_wasm_store

  module Ts_input_encoding = struct
    include Enum_ts_input_encoding
    (** @inline *)
  end

  module Ts_symbol_type = struct
    include Enum_ts_symbol_type
    (** @inline *)
  end

  module Ts_log_type = struct
    include Enum_ts_log_type
    (** @inline *)
  end

  module Ts_quantifier = struct
    include Enum_ts_quantifier
    (** @inline *)
  end

  module Ts_query_predicate_step_type = struct
    include Enum_ts_query_predicate_step_type
    (** @inline *)
  end

  module Ts_query_error = struct
    include Enum_ts_query_error
    (** @inline *)
  end

  (* Function pointer *)
  module Function_pointer_1063 = struct
    type f = unit ptr -> unit

    let f : f fn = F.ptr void @-> returning void

    type t = f Ctypes.static_funptr

    let t : t typ = F.static_funptr f
  end

  (* Function pointer *)
  module Function_pointer_1053 = struct
    type f = Unsigned.size_t -> unit ptr

    let f : f fn = size_t @-> returning (F.ptr void)

    type t = f Ctypes.static_funptr

    let t : t typ = F.static_funptr f
  end

  (* Function pointer *)
  module Function_pointer_1056 = struct
    type f = Unsigned.size_t -> Unsigned.size_t -> unit ptr

    let f : f fn = size_t @-> size_t @-> returning (F.ptr void)

    type t = f Ctypes.static_funptr

    let t : t typ = F.static_funptr f
  end

  (* Function pointer *)
  module Function_pointer_1060 = struct
    type f = unit ptr -> Unsigned.size_t -> unit ptr

    let f : f fn = F.ptr void @-> size_t @-> returning (F.ptr void)

    type t = f Ctypes.static_funptr

    let t : t typ = F.static_funptr f
  end

  (* Function pointer *)
  module Ts_decode_function = struct
    type f =
      Unsigned.uint8 ptr -> Unsigned.uint32 -> int32 ptr -> Unsigned.uint32

    let f : f fn =
      F.ptr (const uint8_t)
      @-> uint32_t
      @-> F.ptr int32_t
      @-> returning uint32_t

    type t = f Ctypes.static_funptr

    let t : t typ = F.static_funptr f
  end

  module Decode_function = struct
    (* model Typedef 663 *)
    type t = Ts_decode_function.t

    let t : Ts_decode_function.t typ = Ts_decode_function.t
  end
  (* declarations *)
end
