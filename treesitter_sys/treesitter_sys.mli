[@@@warning "-33"]

(** {1 treesitter_sys} *)

(**/**)

module Bindomando_C = Bindomando_C

(**/**)

open Ctypes
open Bindomando_C.Types

(** {2 Types} *)

(** OCaml Bindings for Struct [TSLanguage] *)
module Struct_ts_language : sig
  type t = Struct_ts_language.t

  val t : t structure typ

  module Field_types : sig end
end

(** OCaml Bindings for Struct [TSParser] *)
module Struct_ts_parser : sig
  type t = Struct_ts_parser.t

  val t : t structure typ

  module Field_types : sig end
end

(** OCaml Bindings for Struct [TSTree] *)
module Struct_ts_tree : sig
  type t = Struct_ts_tree.t

  val t : t structure typ

  module Field_types : sig end
end

(** OCaml Bindings for Struct [TSQuery] *)
module Struct_ts_query : sig
  type t = Struct_ts_query.t

  val t : t structure typ

  module Field_types : sig end
end

(** OCaml Bindings for Struct [TSQueryCursor] *)
module Struct_ts_query_cursor : sig
  type t = Struct_ts_query_cursor.t

  val t : t structure typ

  module Field_types : sig end
end

(** OCaml Bindings for Struct [TSLookaheadIterator] *)
module Struct_ts_lookahead_iterator : sig
  type t = Struct_ts_lookahead_iterator.t

  val t : t structure typ

  module Field_types : sig end
end

(** OCaml Bindings for Enum [TSInputEncoding] *)
module Enum_ts_input_encoding : sig
  include module type of Enum_ts_input_encoding.Variants
  (** @inline *)

  val t : t typ
  (** Value representing the type *)
end

(** OCaml Bindings for Enum [TSSymbolType] *)
module Enum_ts_symbol_type : sig
  include module type of Enum_ts_symbol_type.Variants
  (** @inline *)

  val t : t typ
  (** Value representing the type *)
end

(** OCaml Bindings for Struct [TSPoint] *)
module Struct_ts_point : sig
  type t = Struct_ts_point.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_point.Fields
    (** @inline *)
  end

  val make :
    (* parameter row has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter column has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t structure

  module Get : sig
    val row : t structure -> Unsigned.uint32
    val column : t structure -> Unsigned.uint32
  end

  module Set : sig
    val row : t structure -> Unsigned.uint32 -> unit
    val column : t structure -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Struct [TSRange] *)
module Struct_ts_range : sig
  type t = Struct_ts_range.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_range.Fields
    (** @inline *)
  end

  val make :
    (* parameter start_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    (* parameter end_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    (* parameter start_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter end_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t structure

  module Get : sig
    val start_point : t structure -> Ts_point.t
    val end_point : t structure -> Ts_point.t
    val start_byte : t structure -> Unsigned.uint32
    val end_byte : t structure -> Unsigned.uint32
  end

  module Set : sig
    val start_point : t structure -> Ts_point.t -> unit
    val end_point : t structure -> Ts_point.t -> unit
    val start_byte : t structure -> Unsigned.uint32 -> unit
    val end_byte : t structure -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Struct [TSInput] *)
module Struct_ts_input : sig
  type t = Struct_ts_input.t

  val t : t structure typ

  module Field_types : sig
    module Read : sig
      type f =
        unit ptr ->
        Unsigned.uint32 ->
        Ts_point.t ->
        Unsigned.uint32 ptr ->
        char ptr

      val f : f fn

      type t = f Ctypes.static_funptr

      val t : t typ
    end
  end

  module Fields : sig
    include module type of Struct_ts_input.Fields
    (** @inline *)
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter read has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 678,
  "type_id": 677,
  "module": "Function_pointer_678",
  "type": "Function_pointer_678.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_678.t",
  "fn_type":
    "unit ptr -> Unsigned.uint32 -> Ts_point.t -> Unsigned.uint32 ptr -> char ptr",
  "fn_type_value":
    "F.ptr (void) @-> uint32_t @-> Ts_point.t @-> F.ptr (uint32_t) @-> returning (F.ptr (const (char)))",
  "skip": false,
  "dependencies": [
                    11,
                    22,
                    63,
                    205,
                    669,
                    669,
                    674,
                    675,
                    676,
                    677,
                    678
                  ],
  "parameters":
    {
      "payload": 675,
      "byte_index": 205,
      "position": 669,
      "bytes_read": 676
    },
  "agg_id": 672
} *)
    Field_types.Read.t ->
    (* parameter encoding has type {
  "MODEL_TYPE": "Typedef",
  "id": 665,
  "module": "Ts_input_encoding",
  "name": "ts_input_encoding",
  "c_name": "TSInputEncoding",
  "skip": false,
  "type": "Ts_input_encoding.t",
  "type_value": "Ts_input_encoding.t",
  "type_id": 664,
  "dependencies": [
                    9,
                    664
                  ],
  "docs": null,
  "final_type_id": 664,
  "is_typedef": true
} *)
    Ts_input_encoding.t ->
    (* parameter decode has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 662,
  "name": "ts_decode_function",
  "c_name": "TSDecodeFunction",
  "module": "Ts_decode_function",
  "skip": false,
  "type": "Ts_decode_function.t",
  "type_value": "Ts_decode_function.t",
  "fn_type":
    "Unsigned.uint8 ptr -> Unsigned.uint32 -> int32 ptr -> Unsigned.uint32",
  "fn_type_value":
    "F.ptr (const (uint8_t)) @-> uint32_t @-> F.ptr (int32_t) @-> returning (uint32_t)",
  "type_id": 660,
  "parameters": {
                  "string": 658,
                  "length": 205,
                  "code_point": 659
                },
  "dependencies": [
                    3,
                    9,
                    11,
                    106,
                    203,
                    205,
                    658,
                    659,
                    660,
                    661
                  ],
  "docs": null,
  "is_typedef": true
} *)
    Ts_decode_function.t ->
    t structure

  module Get : sig
    val payload : t structure -> unit ptr
    val read : t structure -> Field_types.Read.t
    val encoding : t structure -> Ts_input_encoding.t
    val decode : t structure -> Ts_decode_function.t
  end

  module Set : sig
    val payload : t structure -> unit ptr -> unit
    val read : t structure -> Field_types.Read.t -> unit
    val encoding : t structure -> Ts_input_encoding.t -> unit
    val decode : t structure -> Ts_decode_function.t -> unit
  end
end

(** OCaml Bindings for Struct [TSParseState] *)
module Struct_ts_parse_state : sig
  type t = Struct_ts_parse_state.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_parse_state.Fields
    (** @inline *)
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter current_byte_offset has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter has_error has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 682,
  "c_name": "_Bool",
  "name": "bool",
  "type": "bool",
  "type_value": "bool",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    bool ->
    t structure

  module Get : sig
    val payload : t structure -> unit ptr
    val current_byte_offset : t structure -> Unsigned.uint32
    val has_error : t structure -> bool
  end

  module Set : sig
    val payload : t structure -> unit ptr -> unit
    val current_byte_offset : t structure -> Unsigned.uint32 -> unit
    val has_error : t structure -> bool -> unit
  end
end

(** OCaml Bindings for Struct [TSParseOptions] *)
module Struct_ts_parse_options : sig
  type t = Struct_ts_parse_options.t

  val t : t structure typ

  module Field_types : sig
    module Progress_callback : sig
      type f = Ts_parse_state.t ptr -> bool

      val f : f fn

      type t = f Ctypes.static_funptr

      val t : t typ
    end
  end

  module Fields : sig
    include module type of Struct_ts_parse_options.Fields
    (** @inline *)
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter progress_callback has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 688,
  "type_id": 687,
  "module": "Function_pointer_688",
  "type": "Function_pointer_688.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_688.t",
  "fn_type": "Ts_parse_state.t ptr -> bool",
  "fn_type_value": "F.ptr (Ts_parse_state.t) @-> returning (bool)",
  "skip": false,
  "dependencies": [
                    682,
                    683,
                    683,
                    686,
                    687,
                    688
                  ],
  "parameters": {
                  "state": 686
                },
  "agg_id": 684
} *)
    Field_types.Progress_callback.t ->
    t structure

  module Get : sig
    val payload : t structure -> unit ptr
    val progress_callback : t structure -> Field_types.Progress_callback.t
  end

  module Set : sig
    val payload : t structure -> unit ptr -> unit

    val progress_callback :
      t structure -> Field_types.Progress_callback.t -> unit
  end
end

(** OCaml Bindings for Enum [TSLogType] *)
module Enum_ts_log_type : sig
  include module type of Enum_ts_log_type.Variants
  (** @inline *)

  val t : t typ
  (** Value representing the type *)
end

(** OCaml Bindings for Struct [TSLogger] *)
module Struct_ts_logger : sig
  type t = Struct_ts_logger.t

  val t : t structure typ

  module Field_types : sig
    module Log : sig
      type f = unit ptr -> Ts_log_type.t -> char ptr -> unit

      val f : f fn

      type t = f Ctypes.static_funptr

      val t : t typ
    end
  end

  module Fields : sig
    include module type of Struct_ts_logger.Fields
    (** @inline *)
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter log has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 697,
  "type_id": 696,
  "module": "Function_pointer_697",
  "type": "Function_pointer_697.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_697.t",
  "fn_type": "unit ptr -> Ts_log_type.t -> char ptr -> unit",
  "fn_type_value":
    "F.ptr (void) @-> Ts_log_type.t @-> F.ptr (const (char)) @-> returning (void)",
  "skip": false,
  "dependencies": [
                    9,
                    22,
                    63,
                    690,
                    691,
                    694,
                    695,
                    696,
                    697
                  ],
  "parameters": {
                  "payload": 694,
                  "log_type": 691,
                  "buffer": 695
                },
  "agg_id": 692
} *)
    Field_types.Log.t ->
    t structure

  module Get : sig
    val payload : t structure -> unit ptr
    val log : t structure -> Field_types.Log.t
  end

  module Set : sig
    val payload : t structure -> unit ptr -> unit
    val log : t structure -> Field_types.Log.t -> unit
  end
end

(** OCaml Bindings for Struct [TSInputEdit] *)
module Struct_ts_input_edit : sig
  type t = Struct_ts_input_edit.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_input_edit.Fields
    (** @inline *)
  end

  val make :
    (* parameter start_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter old_end_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter new_end_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter start_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    (* parameter old_end_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    (* parameter new_end_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    t structure

  module Get : sig
    val start_byte : t structure -> Unsigned.uint32
    val old_end_byte : t structure -> Unsigned.uint32
    val new_end_byte : t structure -> Unsigned.uint32
    val start_point : t structure -> Ts_point.t
    val old_end_point : t structure -> Ts_point.t
    val new_end_point : t structure -> Ts_point.t
  end

  module Set : sig
    val start_byte : t structure -> Unsigned.uint32 -> unit
    val old_end_byte : t structure -> Unsigned.uint32 -> unit
    val new_end_byte : t structure -> Unsigned.uint32 -> unit
    val start_point : t structure -> Ts_point.t -> unit
    val old_end_point : t structure -> Ts_point.t -> unit
    val new_end_point : t structure -> Ts_point.t -> unit
  end
end

(** OCaml Bindings for Struct [TSNode] *)
module Struct_ts_node : sig
  type t = Struct_ts_node.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_node.Fields
    (** @inline *)
  end

  val make :
    (* parameter context has type {
  "MODEL_TYPE": "Array",
  "type": "Unsigned.uint32 carray",
  "module": "Array_702",
  "size": 4,
  "type_id": 205,
  "type_value": "array 4 (uint32_t)",
  "dependencies": [
                    11,
                    205,
                    702
                  ]
} *)
    Unsigned.uint32 carray ->
    (* parameter id has type null *) unit ptr ->
    (* parameter tree has type null *) Ts_tree.t ptr ->
    t structure

  module Get : sig
    val context : t structure -> Unsigned.uint32 carray
    val id : t structure -> unit ptr
    val tree : t structure -> Ts_tree.t ptr
  end

  module Set : sig
    val context : t structure -> Unsigned.uint32 carray -> unit
    val id : t structure -> unit ptr -> unit
    val tree : t structure -> Ts_tree.t ptr -> unit
  end
end

(** OCaml Bindings for Struct [TSTreeCursor] *)
module Struct_ts_tree_cursor : sig
  type t = Struct_ts_tree_cursor.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_tree_cursor.Fields
    (** @inline *)
  end

  val make :
    (* parameter tree has type null *) unit ptr ->
    (* parameter id has type null *) unit ptr ->
    (* parameter context has type {
  "MODEL_TYPE": "Array",
  "type": "Unsigned.uint32 carray",
  "module": "Array_709",
  "size": 3,
  "type_id": 205,
  "type_value": "array 3 (uint32_t)",
  "dependencies": [
                    11,
                    205,
                    709
                  ]
} *)
    Unsigned.uint32 carray ->
    t structure

  module Get : sig
    val tree : t structure -> unit ptr
    val id : t structure -> unit ptr
    val context : t structure -> Unsigned.uint32 carray
  end

  module Set : sig
    val tree : t structure -> unit ptr -> unit
    val id : t structure -> unit ptr -> unit
    val context : t structure -> Unsigned.uint32 carray -> unit
  end
end

(** OCaml Bindings for Struct [TSQueryCapture] *)
module Struct_ts_query_capture : sig
  type t = Struct_ts_query_capture.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_query_capture.Fields
    (** @inline *)
  end

  val make :
    (* parameter node has type {
  "MODEL_TYPE": "Typedef",
  "id": 705,
  "module": "Ts_node",
  "name": "ts_node",
  "c_name": "TSNode",
  "skip": false,
  "type": "Ts_node.t",
  "type_value": "Ts_node.t",
  "type_id": 701,
  "dependencies": [
                    705
                  ],
  "docs": null,
  "final_type_id": 701,
  "is_typedef": true
} *)
    Ts_node.t ->
    (* parameter index has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t structure

  module Get : sig
    val node : t structure -> Ts_node.t
    val index : t structure -> Unsigned.uint32
  end

  module Set : sig
    val node : t structure -> Ts_node.t -> unit
    val index : t structure -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Enum [TSQuantifier] *)
module Enum_ts_quantifier : sig
  include module type of Enum_ts_quantifier.Variants
  (** @inline *)

  val t : t typ
  (** Value representing the type *)
end

(** OCaml Bindings for Struct [TSQueryMatch] *)
module Struct_ts_query_match : sig
  type t = Struct_ts_query_match.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_query_match.Fields
    (** @inline *)
  end

  val make :
    (* parameter id has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter pattern_index has type {
  "MODEL_TYPE": "Typedef",
  "id": 204,
  "module": "Uint16_t",
  "name": "uint16_t",
  "c_name": "uint16_t",
  "skip": true,
  "type": "Unsigned.uint16",
  "type_value": "uint16_t",
  "type_id": 7,
  "dependencies": [
                    7
                  ],
  "docs": null,
  "final_type_id": 7,
  "is_typedef": true
} *)
    Unsigned.uint16 ->
    (* parameter capture_count has type {
  "MODEL_TYPE": "Typedef",
  "id": 204,
  "module": "Uint16_t",
  "name": "uint16_t",
  "c_name": "uint16_t",
  "skip": true,
  "type": "Unsigned.uint16",
  "type_value": "uint16_t",
  "type_id": 7,
  "dependencies": [
                    7
                  ],
  "docs": null,
  "final_type_id": 7,
  "is_typedef": true
} *)
    Unsigned.uint16 ->
    (* parameter captures has type null *) Ts_query_capture.t ptr ->
    t structure

  module Get : sig
    val id : t structure -> Unsigned.uint32
    val pattern_index : t structure -> Unsigned.uint16
    val capture_count : t structure -> Unsigned.uint16
    val captures : t structure -> Ts_query_capture.t ptr
  end

  module Set : sig
    val id : t structure -> Unsigned.uint32 -> unit
    val pattern_index : t structure -> Unsigned.uint16 -> unit
    val capture_count : t structure -> Unsigned.uint16 -> unit
    val captures : t structure -> Ts_query_capture.t ptr -> unit
  end
end

(** OCaml Bindings for Enum [TSQueryPredicateStepType] *)
module Enum_ts_query_predicate_step_type : sig
  include module type of Enum_ts_query_predicate_step_type.Variants
  (** @inline *)

  val t : t typ
  (** Value representing the type *)
end

(** OCaml Bindings for Struct [TSQueryPredicateStep] *)
module Struct_ts_query_predicate_step : sig
  type t = Struct_ts_query_predicate_step.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_query_predicate_step.Fields
    (** @inline *)
  end

  val make :
    (* parameter type_ has type {
  "MODEL_TYPE": "Typedef",
  "id": 719,
  "module": "Ts_query_predicate_step_type",
  "name": "ts_query_predicate_step_type",
  "c_name": "TSQueryPredicateStepType",
  "skip": false,
  "type": "Ts_query_predicate_step_type.t",
  "type_value": "Ts_query_predicate_step_type.t",
  "type_id": 718,
  "dependencies": [
                    9,
                    718
                  ],
  "docs": null,
  "final_type_id": 718,
  "is_typedef": true
} *)
    Ts_query_predicate_step_type.t ->
    (* parameter value_id has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t structure

  module Get : sig
    val type_ : t structure -> Ts_query_predicate_step_type.t
    val value_id : t structure -> Unsigned.uint32
  end

  module Set : sig
    val type_ : t structure -> Ts_query_predicate_step_type.t -> unit
    val value_id : t structure -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Enum [TSQueryError] *)
module Enum_ts_query_error : sig
  include module type of Enum_ts_query_error.Variants
  (** @inline *)

  val t : t typ
  (** Value representing the type *)
end

(** OCaml Bindings for Struct [TSQueryCursorState] *)
module Struct_ts_query_cursor_state : sig
  type t = Struct_ts_query_cursor_state.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_query_cursor_state.Fields
    (** @inline *)
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter current_byte_offset has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t structure

  module Get : sig
    val payload : t structure -> unit ptr
    val current_byte_offset : t structure -> Unsigned.uint32
  end

  module Set : sig
    val payload : t structure -> unit ptr -> unit
    val current_byte_offset : t structure -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Struct [TSQueryCursorOptions] *)
module Struct_ts_query_cursor_options : sig
  type t = Struct_ts_query_cursor_options.t

  val t : t structure typ

  module Field_types : sig
    module Progress_callback : sig
      type f = Ts_query_cursor_state.t ptr -> bool

      val f : f fn

      type t = f Ctypes.static_funptr

      val t : t typ
    end
  end

  module Fields : sig
    include module type of Struct_ts_query_cursor_options.Fields
    (** @inline *)
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter progress_callback has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 731,
  "type_id": 730,
  "module": "Function_pointer_731",
  "type": "Function_pointer_731.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_731.t",
  "fn_type": "Ts_query_cursor_state.t ptr -> bool",
  "fn_type_value": "F.ptr (Ts_query_cursor_state.t) @-> returning (bool)",
  "skip": false,
  "dependencies": [
                    682,
                    726,
                    726,
                    729,
                    730,
                    731
                  ],
  "parameters": {
                  "state": 729
                },
  "agg_id": 727
} *)
    Field_types.Progress_callback.t ->
    t structure

  module Get : sig
    val payload : t structure -> unit ptr
    val progress_callback : t structure -> Field_types.Progress_callback.t
  end

  module Set : sig
    val payload : t structure -> unit ptr -> unit

    val progress_callback :
      t structure -> Field_types.Progress_callback.t -> unit
  end
end

(** OCaml Bindings for Struct [TSLanguageMetadata] *)
module Struct_ts_language_metadata : sig
  type t = Struct_ts_language_metadata.t

  val t : t structure typ

  module Field_types : sig end

  module Fields : sig
    include module type of Struct_ts_language_metadata.Fields
    (** @inline *)
  end

  val make :
    (* parameter major_version has type {
  "MODEL_TYPE": "Typedef",
  "id": 203,
  "module": "Uint8_t",
  "name": "uint8_t",
  "c_name": "uint8_t",
  "skip": true,
  "type": "Unsigned.uint8",
  "type_value": "uint8_t",
  "type_id": 3,
  "dependencies": [
                    3
                  ],
  "docs": null,
  "final_type_id": 3,
  "is_typedef": true
} *)
    Unsigned.uint8 ->
    (* parameter minor_version has type {
  "MODEL_TYPE": "Typedef",
  "id": 203,
  "module": "Uint8_t",
  "name": "uint8_t",
  "c_name": "uint8_t",
  "skip": true,
  "type": "Unsigned.uint8",
  "type_value": "uint8_t",
  "type_id": 3,
  "dependencies": [
                    3
                  ],
  "docs": null,
  "final_type_id": 3,
  "is_typedef": true
} *)
    Unsigned.uint8 ->
    (* parameter patch_version has type {
  "MODEL_TYPE": "Typedef",
  "id": 203,
  "module": "Uint8_t",
  "name": "uint8_t",
  "c_name": "uint8_t",
  "skip": true,
  "type": "Unsigned.uint8",
  "type_value": "uint8_t",
  "type_id": 3,
  "dependencies": [
                    3
                  ],
  "docs": null,
  "final_type_id": 3,
  "is_typedef": true
} *)
    Unsigned.uint8 ->
    t structure

  module Get : sig
    val major_version : t structure -> Unsigned.uint8
    val minor_version : t structure -> Unsigned.uint8
    val patch_version : t structure -> Unsigned.uint8
  end

  module Set : sig
    val major_version : t structure -> Unsigned.uint8 -> unit
    val minor_version : t structure -> Unsigned.uint8 -> unit
    val patch_version : t structure -> Unsigned.uint8 -> unit
  end
end

(** OCaml Bindings for Struct [wasm_engine_t] *)
module Struct_wasm_engine_t : sig
  type t = Struct_wasm_engine_t.t

  val t : t structure typ

  module Field_types : sig end
end

(** OCaml Bindings for Struct [TSWasmStore] *)
module Struct_ts_wasm_store : sig
  type t = Struct_ts_wasm_store.t

  val t : t structure typ

  module Field_types : sig end
end

(** OCaml Bindings for Type [ts_language] *)
module Ts_language : sig
  include module type of Ts_language
  (** @inline *)
end

(** OCaml Bindings for Type [ts_parser] *)
module Ts_parser : sig
  include module type of Ts_parser
  (** @inline *)
end

(** OCaml Bindings for Type [ts_tree] *)
module Ts_tree : sig
  include module type of Ts_tree
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query] *)
module Ts_query : sig
  include module type of Ts_query
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query_cursor] *)
module Ts_query_cursor : sig
  include module type of Ts_query_cursor
  (** @inline *)
end

(** OCaml Bindings for Type [ts_lookahead_iterator] *)
module Ts_lookahead_iterator : sig
  include module type of Ts_lookahead_iterator
  (** @inline *)
end

(** OCaml Bindings for Type [ts_input_encoding] *)
module Ts_input_encoding : sig
  include module type of Ts_input_encoding
  (** @inline *)
end

(** OCaml Bindings for Type [ts_symbol_type] *)
module Ts_symbol_type : sig
  include module type of Ts_symbol_type
  (** @inline *)
end

(** OCaml Bindings for Type [ts_point] *)
module Ts_point : sig
  include module type of Ts_point
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_point.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_point.Fields
  end

  val make :
    (* parameter row has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter column has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t

  module Get : sig
    val row : t -> Unsigned.uint32
    val column : t -> Unsigned.uint32
  end

  module Set : sig
    val row : t -> Unsigned.uint32 -> unit
    val column : t -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Type [ts_range] *)
module Ts_range : sig
  include module type of Ts_range
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_range.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_range.Fields
  end

  val make :
    (* parameter start_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    (* parameter end_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    (* parameter start_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter end_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t

  module Get : sig
    val start_point : t -> Ts_point.t
    val end_point : t -> Ts_point.t
    val start_byte : t -> Unsigned.uint32
    val end_byte : t -> Unsigned.uint32
  end

  module Set : sig
    val start_point : t -> Ts_point.t -> unit
    val end_point : t -> Ts_point.t -> unit
    val start_byte : t -> Unsigned.uint32 -> unit
    val end_byte : t -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Type [ts_input] *)
module Ts_input : sig
  include module type of Ts_input
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_input.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_input.Fields
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter read has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 678,
  "type_id": 677,
  "module": "Function_pointer_678",
  "type": "Function_pointer_678.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_678.t",
  "fn_type":
    "unit ptr -> Unsigned.uint32 -> Ts_point.t -> Unsigned.uint32 ptr -> char ptr",
  "fn_type_value":
    "F.ptr (void) @-> uint32_t @-> Ts_point.t @-> F.ptr (uint32_t) @-> returning (F.ptr (const (char)))",
  "skip": false,
  "dependencies": [
                    11,
                    22,
                    63,
                    205,
                    669,
                    669,
                    674,
                    675,
                    676,
                    677,
                    678
                  ],
  "parameters":
    {
      "payload": 675,
      "byte_index": 205,
      "position": 669,
      "bytes_read": 676
    },
  "agg_id": 672
} *)
    Field_types.Read.t ->
    (* parameter encoding has type {
  "MODEL_TYPE": "Typedef",
  "id": 665,
  "module": "Ts_input_encoding",
  "name": "ts_input_encoding",
  "c_name": "TSInputEncoding",
  "skip": false,
  "type": "Ts_input_encoding.t",
  "type_value": "Ts_input_encoding.t",
  "type_id": 664,
  "dependencies": [
                    9,
                    664
                  ],
  "docs": null,
  "final_type_id": 664,
  "is_typedef": true
} *)
    Ts_input_encoding.t ->
    (* parameter decode has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 662,
  "name": "ts_decode_function",
  "c_name": "TSDecodeFunction",
  "module": "Ts_decode_function",
  "skip": false,
  "type": "Ts_decode_function.t",
  "type_value": "Ts_decode_function.t",
  "fn_type":
    "Unsigned.uint8 ptr -> Unsigned.uint32 -> int32 ptr -> Unsigned.uint32",
  "fn_type_value":
    "F.ptr (const (uint8_t)) @-> uint32_t @-> F.ptr (int32_t) @-> returning (uint32_t)",
  "type_id": 660,
  "parameters": {
                  "string": 658,
                  "length": 205,
                  "code_point": 659
                },
  "dependencies": [
                    3,
                    9,
                    11,
                    106,
                    203,
                    205,
                    658,
                    659,
                    660,
                    661
                  ],
  "docs": null,
  "is_typedef": true
} *)
    Ts_decode_function.t ->
    t

  module Get : sig
    val payload : t -> unit ptr
    val read : t -> Field_types.Read.t
    val encoding : t -> Ts_input_encoding.t
    val decode : t -> Ts_decode_function.t
  end

  module Set : sig
    val payload : t -> unit ptr -> unit
    val read : t -> Field_types.Read.t -> unit
    val encoding : t -> Ts_input_encoding.t -> unit
    val decode : t -> Ts_decode_function.t -> unit
  end
end

(** OCaml Bindings for Type [ts_parse_state] *)
module Ts_parse_state : sig
  include module type of Ts_parse_state
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_parse_state.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_parse_state.Fields
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter current_byte_offset has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter has_error has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 682,
  "c_name": "_Bool",
  "name": "bool",
  "type": "bool",
  "type_value": "bool",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    bool ->
    t

  module Get : sig
    val payload : t -> unit ptr
    val current_byte_offset : t -> Unsigned.uint32
    val has_error : t -> bool
  end

  module Set : sig
    val payload : t -> unit ptr -> unit
    val current_byte_offset : t -> Unsigned.uint32 -> unit
    val has_error : t -> bool -> unit
  end
end

(** OCaml Bindings for Type [ts_parse_options] *)
module Ts_parse_options : sig
  include module type of Ts_parse_options
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_parse_options.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_parse_options.Fields
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter progress_callback has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 688,
  "type_id": 687,
  "module": "Function_pointer_688",
  "type": "Function_pointer_688.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_688.t",
  "fn_type": "Ts_parse_state.t ptr -> bool",
  "fn_type_value": "F.ptr (Ts_parse_state.t) @-> returning (bool)",
  "skip": false,
  "dependencies": [
                    682,
                    683,
                    683,
                    686,
                    687,
                    688
                  ],
  "parameters": {
                  "state": 686
                },
  "agg_id": 684
} *)
    Field_types.Progress_callback.t ->
    t

  module Get : sig
    val payload : t -> unit ptr
    val progress_callback : t -> Field_types.Progress_callback.t
  end

  module Set : sig
    val payload : t -> unit ptr -> unit
    val progress_callback : t -> Field_types.Progress_callback.t -> unit
  end
end

(** OCaml Bindings for Type [ts_log_type] *)
module Ts_log_type : sig
  include module type of Ts_log_type
  (** @inline *)
end

(** OCaml Bindings for Type [ts_logger] *)
module Ts_logger : sig
  include module type of Ts_logger
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_logger.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_logger.Fields
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter log has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 697,
  "type_id": 696,
  "module": "Function_pointer_697",
  "type": "Function_pointer_697.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_697.t",
  "fn_type": "unit ptr -> Ts_log_type.t -> char ptr -> unit",
  "fn_type_value":
    "F.ptr (void) @-> Ts_log_type.t @-> F.ptr (const (char)) @-> returning (void)",
  "skip": false,
  "dependencies": [
                    9,
                    22,
                    63,
                    690,
                    691,
                    694,
                    695,
                    696,
                    697
                  ],
  "parameters": {
                  "payload": 694,
                  "log_type": 691,
                  "buffer": 695
                },
  "agg_id": 692
} *)
    Field_types.Log.t ->
    t

  module Get : sig
    val payload : t -> unit ptr
    val log : t -> Field_types.Log.t
  end

  module Set : sig
    val payload : t -> unit ptr -> unit
    val log : t -> Field_types.Log.t -> unit
  end
end

(** OCaml Bindings for Type [ts_input_edit] A summary of a change to a text
    document.

    The [start_byte] and [start_point] values must be less than or equal to the
    [old_end_byte] and [old_end_point] values, respectively. Passing an edit
    that violates these invariants may produce nonsensical results. *)
module Ts_input_edit : sig
  include module type of Ts_input_edit
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_input_edit.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_input_edit.Fields
  end

  val make :
    (* parameter start_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter old_end_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter new_end_byte has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter start_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    (* parameter old_end_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    (* parameter new_end_point has type {
  "MODEL_TYPE": "Typedef",
  "id": 669,
  "module": "Ts_point",
  "name": "ts_point",
  "c_name": "TSPoint",
  "skip": false,
  "type": "Ts_point.t",
  "type_value": "Ts_point.t",
  "type_id": 668,
  "dependencies": [
                    669
                  ],
  "docs": null,
  "final_type_id": 668,
  "is_typedef": true
} *)
    Ts_point.t ->
    t

  module Get : sig
    val start_byte : t -> Unsigned.uint32
    val old_end_byte : t -> Unsigned.uint32
    val new_end_byte : t -> Unsigned.uint32
    val start_point : t -> Ts_point.t
    val old_end_point : t -> Ts_point.t
    val new_end_point : t -> Ts_point.t
  end

  module Set : sig
    val start_byte : t -> Unsigned.uint32 -> unit
    val old_end_byte : t -> Unsigned.uint32 -> unit
    val new_end_byte : t -> Unsigned.uint32 -> unit
    val start_point : t -> Ts_point.t -> unit
    val old_end_point : t -> Ts_point.t -> unit
    val new_end_point : t -> Ts_point.t -> unit
  end
end

(** OCaml Bindings for Type [ts_node] *)
module Ts_node : sig
  include module type of Ts_node
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_node.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_node.Fields
  end

  val make :
    (* parameter context has type {
  "MODEL_TYPE": "Array",
  "type": "Unsigned.uint32 carray",
  "module": "Array_702",
  "size": 4,
  "type_id": 205,
  "type_value": "array 4 (uint32_t)",
  "dependencies": [
                    11,
                    205,
                    702
                  ]
} *)
    Unsigned.uint32 carray ->
    (* parameter id has type null *) unit ptr ->
    (* parameter tree has type null *) Ts_tree.t ptr ->
    t

  module Get : sig
    val context : t -> Unsigned.uint32 carray
    val id : t -> unit ptr
    val tree : t -> Ts_tree.t ptr
  end

  module Set : sig
    val context : t -> Unsigned.uint32 carray -> unit
    val id : t -> unit ptr -> unit
    val tree : t -> Ts_tree.t ptr -> unit
  end
end

(** OCaml Bindings for Type [ts_tree_cursor] *)
module Ts_tree_cursor : sig
  include module type of Ts_tree_cursor
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_tree_cursor.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_tree_cursor.Fields
  end

  val make :
    (* parameter tree has type null *) unit ptr ->
    (* parameter id has type null *) unit ptr ->
    (* parameter context has type {
  "MODEL_TYPE": "Array",
  "type": "Unsigned.uint32 carray",
  "module": "Array_709",
  "size": 3,
  "type_id": 205,
  "type_value": "array 3 (uint32_t)",
  "dependencies": [
                    11,
                    205,
                    709
                  ]
} *)
    Unsigned.uint32 carray ->
    t

  module Get : sig
    val tree : t -> unit ptr
    val id : t -> unit ptr
    val context : t -> Unsigned.uint32 carray
  end

  module Set : sig
    val tree : t -> unit ptr -> unit
    val id : t -> unit ptr -> unit
    val context : t -> Unsigned.uint32 carray -> unit
  end
end

(** OCaml Bindings for Type [ts_query_capture] *)
module Ts_query_capture : sig
  include module type of Ts_query_capture
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_query_capture.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_query_capture.Fields
  end

  val make :
    (* parameter node has type {
  "MODEL_TYPE": "Typedef",
  "id": 705,
  "module": "Ts_node",
  "name": "ts_node",
  "c_name": "TSNode",
  "skip": false,
  "type": "Ts_node.t",
  "type_value": "Ts_node.t",
  "type_id": 701,
  "dependencies": [
                    705
                  ],
  "docs": null,
  "final_type_id": 701,
  "is_typedef": true
} *)
    Ts_node.t ->
    (* parameter index has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t

  module Get : sig
    val node : t -> Ts_node.t
    val index : t -> Unsigned.uint32
  end

  module Set : sig
    val node : t -> Ts_node.t -> unit
    val index : t -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Type [ts_quantifier] *)
module Ts_quantifier : sig
  include module type of Ts_quantifier
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query_match] *)
module Ts_query_match : sig
  include module type of Ts_query_match
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_query_match.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_query_match.Fields
  end

  val make :
    (* parameter id has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    (* parameter pattern_index has type {
  "MODEL_TYPE": "Typedef",
  "id": 204,
  "module": "Uint16_t",
  "name": "uint16_t",
  "c_name": "uint16_t",
  "skip": true,
  "type": "Unsigned.uint16",
  "type_value": "uint16_t",
  "type_id": 7,
  "dependencies": [
                    7
                  ],
  "docs": null,
  "final_type_id": 7,
  "is_typedef": true
} *)
    Unsigned.uint16 ->
    (* parameter capture_count has type {
  "MODEL_TYPE": "Typedef",
  "id": 204,
  "module": "Uint16_t",
  "name": "uint16_t",
  "c_name": "uint16_t",
  "skip": true,
  "type": "Unsigned.uint16",
  "type_value": "uint16_t",
  "type_id": 7,
  "dependencies": [
                    7
                  ],
  "docs": null,
  "final_type_id": 7,
  "is_typedef": true
} *)
    Unsigned.uint16 ->
    (* parameter captures has type null *) Ts_query_capture.t ptr ->
    t

  module Get : sig
    val id : t -> Unsigned.uint32
    val pattern_index : t -> Unsigned.uint16
    val capture_count : t -> Unsigned.uint16
    val captures : t -> Ts_query_capture.t ptr
  end

  module Set : sig
    val id : t -> Unsigned.uint32 -> unit
    val pattern_index : t -> Unsigned.uint16 -> unit
    val capture_count : t -> Unsigned.uint16 -> unit
    val captures : t -> Ts_query_capture.t ptr -> unit
  end
end

(** OCaml Bindings for Type [ts_query_predicate_step_type] *)
module Ts_query_predicate_step_type : sig
  include module type of Ts_query_predicate_step_type
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query_predicate_step] *)
module Ts_query_predicate_step : sig
  include module type of Ts_query_predicate_step
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_query_predicate_step.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_query_predicate_step.Fields
  end

  val make :
    (* parameter type_ has type {
  "MODEL_TYPE": "Typedef",
  "id": 719,
  "module": "Ts_query_predicate_step_type",
  "name": "ts_query_predicate_step_type",
  "c_name": "TSQueryPredicateStepType",
  "skip": false,
  "type": "Ts_query_predicate_step_type.t",
  "type_value": "Ts_query_predicate_step_type.t",
  "type_id": 718,
  "dependencies": [
                    9,
                    718
                  ],
  "docs": null,
  "final_type_id": 718,
  "is_typedef": true
} *)
    Ts_query_predicate_step_type.t ->
    (* parameter value_id has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t

  module Get : sig
    val type_ : t -> Ts_query_predicate_step_type.t
    val value_id : t -> Unsigned.uint32
  end

  module Set : sig
    val type_ : t -> Ts_query_predicate_step_type.t -> unit
    val value_id : t -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Type [ts_query_error] *)
module Ts_query_error : sig
  include module type of Ts_query_error
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query_cursor_state] *)
module Ts_query_cursor_state : sig
  include module type of Ts_query_cursor_state
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_query_cursor_state.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_query_cursor_state.Fields
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter current_byte_offset has type {
  "MODEL_TYPE": "Typedef",
  "id": 205,
  "module": "Uint32_t",
  "name": "uint32_t",
  "c_name": "uint32_t",
  "skip": true,
  "type": "Unsigned.uint32",
  "type_value": "uint32_t",
  "type_id": 11,
  "dependencies": [
                    11
                  ],
  "docs": null,
  "final_type_id": 11,
  "is_typedef": true
} *)
    Unsigned.uint32 ->
    t

  module Get : sig
    val payload : t -> unit ptr
    val current_byte_offset : t -> Unsigned.uint32
  end

  module Set : sig
    val payload : t -> unit ptr -> unit
    val current_byte_offset : t -> Unsigned.uint32 -> unit
  end
end

(** OCaml Bindings for Type [ts_query_cursor_options] *)
module Ts_query_cursor_options : sig
  include module type of Ts_query_cursor_options
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_query_cursor_options.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_query_cursor_options.Fields
  end

  val make :
    (* parameter payload has type null *) unit ptr ->
    (* parameter progress_callback has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 731,
  "type_id": 730,
  "module": "Function_pointer_731",
  "type": "Function_pointer_731.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_731.t",
  "fn_type": "Ts_query_cursor_state.t ptr -> bool",
  "fn_type_value": "F.ptr (Ts_query_cursor_state.t) @-> returning (bool)",
  "skip": false,
  "dependencies": [
                    682,
                    726,
                    726,
                    729,
                    730,
                    731
                  ],
  "parameters": {
                  "state": 729
                },
  "agg_id": 727
} *)
    Field_types.Progress_callback.t ->
    t

  module Get : sig
    val payload : t -> unit ptr
    val progress_callback : t -> Field_types.Progress_callback.t
  end

  module Set : sig
    val payload : t -> unit ptr -> unit
    val progress_callback : t -> Field_types.Progress_callback.t -> unit
  end
end

(** OCaml Bindings for Type [ts_language_metadata] The metadata associated with
    a language.

    Currently, this metadata can be used to check the
    {{:https://semver.org/}Semantic Version} of the language. This version
    information should be used to signal if a given parser might be incompatible
    with existing queries when upgrading between major versions, or minor
    versions if it's in zerover. *)
module Ts_language_metadata : sig
  include module type of Ts_language_metadata
  (** @inline *)

  module Field_types : sig
    include module type of Struct_ts_language_metadata.Field_types
  end

  module Fields : sig
    include module type of Struct_ts_language_metadata.Fields
  end

  val make :
    (* parameter major_version has type {
  "MODEL_TYPE": "Typedef",
  "id": 203,
  "module": "Uint8_t",
  "name": "uint8_t",
  "c_name": "uint8_t",
  "skip": true,
  "type": "Unsigned.uint8",
  "type_value": "uint8_t",
  "type_id": 3,
  "dependencies": [
                    3
                  ],
  "docs": null,
  "final_type_id": 3,
  "is_typedef": true
} *)
    Unsigned.uint8 ->
    (* parameter minor_version has type {
  "MODEL_TYPE": "Typedef",
  "id": 203,
  "module": "Uint8_t",
  "name": "uint8_t",
  "c_name": "uint8_t",
  "skip": true,
  "type": "Unsigned.uint8",
  "type_value": "uint8_t",
  "type_id": 3,
  "dependencies": [
                    3
                  ],
  "docs": null,
  "final_type_id": 3,
  "is_typedef": true
} *)
    Unsigned.uint8 ->
    (* parameter patch_version has type {
  "MODEL_TYPE": "Typedef",
  "id": 203,
  "module": "Uint8_t",
  "name": "uint8_t",
  "c_name": "uint8_t",
  "skip": true,
  "type": "Unsigned.uint8",
  "type_value": "uint8_t",
  "type_id": 3,
  "dependencies": [
                    3
                  ],
  "docs": null,
  "final_type_id": 3,
  "is_typedef": true
} *)
    Unsigned.uint8 ->
    t

  module Get : sig
    val major_version : t -> Unsigned.uint8
    val minor_version : t -> Unsigned.uint8
    val patch_version : t -> Unsigned.uint8
  end

  module Set : sig
    val major_version : t -> Unsigned.uint8 -> unit
    val minor_version : t -> Unsigned.uint8 -> unit
    val patch_version : t -> Unsigned.uint8 -> unit
  end
end

(** OCaml Bindings for Type [ts_wasm_engine] *)
module Ts_wasm_engine : sig
  include module type of Ts_wasm_engine
  (** @inline *)
end

(** OCaml Bindings for Type [ts_wasm_store] *)
module Ts_wasm_store : sig
  include module type of Ts_wasm_store
  (** @inline *)
end

(** OCaml Bindings for Type [ts_state_id] *)
module Ts_state_id : sig
  include module type of Ts_state_id
  (** @inline *)
end

(** OCaml Bindings for Type [ts_symbol] *)
module Ts_symbol : sig
  include module type of Ts_symbol
  (** @inline *)
end

(** OCaml Bindings for Type [ts_field_id] *)
module Ts_field_id : sig
  include module type of Ts_field_id
  (** @inline *)
end

module Function_pointer_1063 : sig
  include module type of Function_pointer_1063
  (** @inline *)

  module Ptr : sig
    include module type of
        (val Foreign.dynamic_funptr ~runtime_lock:false
               ~thread_registration:true f)
  end
end

module Function_pointer_1053 : sig
  include module type of Function_pointer_1053
  (** @inline *)

  module Ptr : sig
    include module type of
        (val Foreign.dynamic_funptr ~runtime_lock:false
               ~thread_registration:true f)
  end
end

module Function_pointer_1056 : sig
  include module type of Function_pointer_1056
  (** @inline *)

  module Ptr : sig
    include module type of
        (val Foreign.dynamic_funptr ~runtime_lock:false
               ~thread_registration:true f)
  end
end

module Ts_decode_function : sig
  include module type of Ts_decode_function
  (** @inline *)

  module Ptr : sig
    include module type of
        (val Foreign.dynamic_funptr ~runtime_lock:false
               ~thread_registration:true f)
  end
end

module Function_pointer_1060 : sig
  include module type of Function_pointer_1060
  (** @inline *)

  module Ptr : sig
    include module type of
        (val Foreign.dynamic_funptr ~runtime_lock:false
               ~thread_registration:true f)
  end
end

(** OCaml Bindings for Type [decode_function] *)
module Decode_function : sig
  include module type of Decode_function
  (** @inline *)
end

(* Function parameter types *)

module Function_ts_language_abi_version : sig end
module Function_ts_language_copy : sig end
module Function_ts_language_delete : sig end
module Function_ts_language_field_count : sig end
module Function_ts_language_field_id_for_name : sig end

module Function_ts_language_field_name_for_id : sig
  module Id : sig
    include module type of Ts_field_id
  end
end

module Function_ts_language_metadata : sig end
module Function_ts_language_name : sig end

module Function_ts_language_next_state : sig
  module State : sig
    include module type of Ts_state_id
  end

  module Symbol : sig
    include module type of Ts_symbol
  end
end

module Function_ts_language_state_count : sig end

module Function_ts_language_subtypes : sig
  module Supertype : sig
    include module type of Ts_symbol
  end
end

module Function_ts_language_supertypes : sig end
module Function_ts_language_symbol_count : sig end
module Function_ts_language_symbol_for_name : sig end

module Function_ts_language_symbol_name : sig
  module Symbol : sig
    include module type of Ts_symbol
  end
end

module Function_ts_language_symbol_type : sig
  module Symbol : sig
    include module type of Ts_symbol
  end
end

module Function_ts_lookahead_iterator_current_symbol : sig end
module Function_ts_lookahead_iterator_current_symbol_name : sig end
module Function_ts_lookahead_iterator_delete : sig end
module Function_ts_lookahead_iterator_language : sig end

module Function_ts_lookahead_iterator_new : sig
  module State : sig
    include module type of Ts_state_id
  end
end

module Function_ts_lookahead_iterator_next : sig end

module Function_ts_lookahead_iterator_reset : sig
  module State : sig
    include module type of Ts_state_id
  end
end

module Function_ts_lookahead_iterator_reset_state : sig
  module State : sig
    include module type of Ts_state_id
  end
end

module Function_ts_node_child : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_child_by_field_id : sig
  module Self : sig
    include module type of Ts_node
  end

  module Field_id : sig
    include module type of Ts_field_id
  end
end

module Function_ts_node_child_by_field_name : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_child_count : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_child_with_descendant : sig
  module Self : sig
    include module type of Ts_node
  end

  module Descendant : sig
    include module type of Ts_node
  end
end

module Function_ts_node_descendant_count : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_descendant_for_byte_range : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_descendant_for_point_range : sig
  module Self : sig
    include module type of Ts_node
  end

  module Start : sig
    include module type of Ts_point
  end

  module End : sig
    include module type of Ts_point
  end
end

module Function_ts_node_edit : sig end

module Function_ts_node_end_byte : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_end_point : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_eq : sig
  module Self : sig
    include module type of Ts_node
  end

  module Other : sig
    include module type of Ts_node
  end
end

module Function_ts_node_field_name_for_child : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_field_name_for_named_child : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_first_child_for_byte : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_first_named_child_for_byte : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_grammar_symbol : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_grammar_type : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_has_changes : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_has_error : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_is_error : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_is_extra : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_is_missing : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_is_named : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_is_null : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_language : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_named_child : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_named_child_count : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_named_descendant_for_byte_range : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_named_descendant_for_point_range : sig
  module Self : sig
    include module type of Ts_node
  end

  module Start : sig
    include module type of Ts_point
  end

  module End : sig
    include module type of Ts_point
  end
end

module Function_ts_node_next_named_sibling : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_next_parse_state : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_next_sibling : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_parent : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_parse_state : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_prev_named_sibling : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_prev_sibling : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_start_byte : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_start_point : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_string : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_symbol : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_node_type : sig
  module Self : sig
    include module type of Ts_node
  end
end

module Function_ts_parser_delete : sig end
module Function_ts_parser_included_ranges : sig end
module Function_ts_parser_language : sig end
module Function_ts_parser_logger : sig end
module Function_ts_parser_new : sig end

module Function_ts_parser_parse : sig
  module Input : sig
    include module type of Ts_input
  end
end

module Function_ts_parser_parse_string : sig end

module Function_ts_parser_parse_string_encoding : sig
  module Encoding : sig
    include module type of Ts_input_encoding
  end
end

module Function_ts_parser_parse_with_options : sig
  module Input : sig
    include module type of Ts_input
  end

  module Parse_options : sig
    include module type of Ts_parse_options
  end
end

module Function_ts_parser_print_dot_graphs : sig end
module Function_ts_parser_reset : sig end
module Function_ts_parser_set_included_ranges : sig end
module Function_ts_parser_set_language : sig end

module Function_ts_parser_set_logger : sig
  module Logger : sig
    include module type of Ts_logger
  end
end

module Function_ts_point_edit : sig end
module Function_ts_query_capture_count : sig end
module Function_ts_query_capture_name_for_id : sig end
module Function_ts_query_capture_quantifier_for_id : sig end
module Function_ts_query_cursor_delete : sig end
module Function_ts_query_cursor_did_exceed_match_limit : sig end

module Function_ts_query_cursor_exec : sig
  module Node : sig
    include module type of Ts_node
  end
end

module Function_ts_query_cursor_exec_with_options : sig
  module Node : sig
    include module type of Ts_node
  end
end

module Function_ts_query_cursor_match_limit : sig end
module Function_ts_query_cursor_new : sig end
module Function_ts_query_cursor_next_capture : sig end
module Function_ts_query_cursor_next_match : sig end
module Function_ts_query_cursor_remove_match : sig end
module Function_ts_query_cursor_set_byte_range : sig end
module Function_ts_query_cursor_set_containing_byte_range : sig end

module Function_ts_query_cursor_set_containing_point_range : sig
  module Start_point : sig
    include module type of Ts_point
  end

  module End_point : sig
    include module type of Ts_point
  end
end

module Function_ts_query_cursor_set_match_limit : sig end
module Function_ts_query_cursor_set_max_start_depth : sig end

module Function_ts_query_cursor_set_point_range : sig
  module Start_point : sig
    include module type of Ts_point
  end

  module End_point : sig
    include module type of Ts_point
  end
end

module Function_ts_query_delete : sig end
module Function_ts_query_disable_capture : sig end
module Function_ts_query_disable_pattern : sig end
module Function_ts_query_end_byte_for_pattern : sig end
module Function_ts_query_is_pattern_guaranteed_at_step : sig end
module Function_ts_query_is_pattern_non_local : sig end
module Function_ts_query_is_pattern_rooted : sig end
module Function_ts_query_new : sig end
module Function_ts_query_pattern_count : sig end
module Function_ts_query_predicates_for_pattern : sig end
module Function_ts_query_start_byte_for_pattern : sig end
module Function_ts_query_string_count : sig end
module Function_ts_query_string_value_for_id : sig end
module Function_ts_range_edit : sig end

module Function_ts_set_allocator : sig
  module New_malloc : sig
    include module type of Function_pointer_1053
  end

  module New_calloc : sig
    include module type of Function_pointer_1056
  end

  module New_realloc : sig
    include module type of Function_pointer_1060
  end

  module New_free : sig
    include module type of Function_pointer_1063
  end
end

module Function_ts_tree_copy : sig end
module Function_ts_tree_cursor_copy : sig end
module Function_ts_tree_cursor_current_depth : sig end
module Function_ts_tree_cursor_current_descendant_index : sig end
module Function_ts_tree_cursor_current_field_id : sig end
module Function_ts_tree_cursor_current_field_name : sig end
module Function_ts_tree_cursor_current_node : sig end
module Function_ts_tree_cursor_delete : sig end
module Function_ts_tree_cursor_goto_descendant : sig end
module Function_ts_tree_cursor_goto_first_child : sig end
module Function_ts_tree_cursor_goto_first_child_for_byte : sig end

module Function_ts_tree_cursor_goto_first_child_for_point : sig
  module Goal_point : sig
    include module type of Ts_point
  end
end

module Function_ts_tree_cursor_goto_last_child : sig end
module Function_ts_tree_cursor_goto_next_sibling : sig end
module Function_ts_tree_cursor_goto_parent : sig end
module Function_ts_tree_cursor_goto_previous_sibling : sig end

module Function_ts_tree_cursor_new : sig
  module Node : sig
    include module type of Ts_node
  end
end

module Function_ts_tree_cursor_reset : sig
  module Node : sig
    include module type of Ts_node
  end
end

module Function_ts_tree_cursor_reset_to : sig end
module Function_ts_tree_delete : sig end
module Function_ts_tree_edit : sig end
module Function_ts_tree_get_changed_ranges : sig end
module Function_ts_tree_included_ranges : sig end
module Function_ts_tree_language : sig end
module Function_ts_tree_print_dot_graph : sig end
module Function_ts_tree_root_node : sig end

module Function_ts_tree_root_node_with_offset : sig
  module Offset_extent : sig
    include module type of Ts_point
  end
end

(** {2 Functions} *)

val ts_language_abi_version : Ts_language.t ptr -> Unsigned.uint32
(** [ts_language_abi_version self]: Get the ABI version number for this
    language. This version number is used to ensure that languages were
    generated by a compatible version of Tree-sitter.

    See also [[ts_parser_set_language]].*)

val ts_language_copy : Ts_language.t ptr -> Ts_language.t ptr
(** [ts_language_copy self]: Get another reference to the given language.*)

val ts_language_delete : Ts_language.t ptr -> unit
(** [ts_language_delete self]: Free any dynamically-allocated resources for this
    language, if this is the last reference.*)

val ts_language_field_count : Ts_language.t ptr -> Unsigned.uint32
(** [ts_language_field_count self]: Get the number of distinct field names in
    the language.*)

val ts_language_field_id_for_name :
  Ts_language.t ptr -> char ptr -> Unsigned.uint32 -> Ts_field_id.t
(** [ts_language_field_id_for_name self name name_length]: Get the numerical id
    for the given field name string.*)

val ts_language_field_name_for_id :
  Ts_language.t ptr -> Ts_field_id.t -> char ptr
(** [ts_language_field_name_for_id self id]: Get the field name string for the
    given numerical id.*)

val ts_language_metadata : Ts_language.t ptr -> Ts_language_metadata.t ptr
(** [ts_language_metadata self]: Get the metadata for this language. This
    information is generated by the CLI, and relies on the language author
    providing the correct metadata in the language's [tree-sitter.json] file.

    See also [[TSMetadata]].*)

val ts_language_name : Ts_language.t ptr -> char ptr
(** [ts_language_name self]: Get the name of this language. This returns [NULL]
    in older parsers.*)

val ts_language_next_state :
  Ts_language.t ptr -> Ts_state_id.t -> Ts_symbol.t -> Ts_state_id.t
(** [ts_language_next_state self state symbol]: Get the next parse state.
    Combine this with lookahead iterators to generate completion suggestions or
    valid symbols in error nodes. Use [[ts_node_grammar_symbol]] for valid
    symbols.*)

val ts_language_state_count : Ts_language.t ptr -> Unsigned.uint32
(** [ts_language_state_count self]: Get the number of valid states in this
    language.*)

val ts_language_subtypes :
  Ts_language.t ptr -> Ts_symbol.t -> Unsigned.uint32 ptr -> Ts_symbol.t ptr
(** [ts_language_subtypes self supertype length]: Get a list of all subtype
    symbol ids for a given supertype symbol.

    See [[ts_language_supertypes]] for fetching all supertype symbols.*)

val ts_language_supertypes :
  Ts_language.t ptr -> Unsigned.uint32 ptr -> Ts_symbol.t ptr
(** [ts_language_supertypes self length]: Get a list of all supertype symbols
    for the language.*)

val ts_language_symbol_count : Ts_language.t ptr -> Unsigned.uint32
(** [ts_language_symbol_count self]: Get the number of distinct node types in
    the language.*)

val ts_language_symbol_for_name :
  Ts_language.t ptr -> char ptr -> Unsigned.uint32 -> bool -> Ts_symbol.t
(** [ts_language_symbol_for_name self string length is_named]: Get the numerical
    id for the given node type string.*)

val ts_language_symbol_name : Ts_language.t ptr -> Ts_symbol.t -> char ptr
(** [ts_language_symbol_name self symbol]: Get a node type string for the given
    numerical id.*)

val ts_language_symbol_type :
  Ts_language.t ptr -> Ts_symbol.t -> Ts_symbol_type.t
(** [ts_language_symbol_type self symbol]: Check whether the given node type id
    belongs to named nodes, anonymous nodes, or a hidden nodes.

    See also [[ts_node_is_named]]. Hidden nodes are never returned from the API.*)

val ts_lookahead_iterator_current_symbol :
  Ts_lookahead_iterator.t ptr -> Ts_symbol.t
(** [ts_lookahead_iterator_current_symbol self]: Get the current symbol of the
    lookahead iterator;*)

val ts_lookahead_iterator_current_symbol_name :
  Ts_lookahead_iterator.t ptr -> char ptr
(** [ts_lookahead_iterator_current_symbol_name self]: Get the current symbol
    type of the lookahead iterator as a null terminated string.*)

val ts_lookahead_iterator_delete : Ts_lookahead_iterator.t ptr -> unit
(** [ts_lookahead_iterator_delete self]: Delete a lookahead iterator freeing all
    the memory used.*)

val ts_lookahead_iterator_language :
  Ts_lookahead_iterator.t ptr -> Ts_language.t ptr
(** [ts_lookahead_iterator_language self]: Get the current language of the
    lookahead iterator.*)

val ts_lookahead_iterator_new :
  Ts_language.t ptr -> Ts_state_id.t -> Ts_lookahead_iterator.t ptr
(** [ts_lookahead_iterator_new self state]: Create a new lookahead iterator for
    the given language and parse state.

    This returns [NULL] if state is invalid for the language.

    Repeatedly using [[ts_lookahead_iterator_next]] and
    [[ts_lookahead_iterator_current_symbol]] will generate valid symbols in the
    given parse state. Newly created lookahead iterators will contain the
    [ERROR] symbol.

    Lookahead iterators can be useful to generate suggestions and improve syntax
    error diagnostics. To get symbols valid in an ERROR node, use the lookahead
    iterator on its first leaf node state. For [MISSING] nodes, a lookahead
    iterator created on the previous non-extra leaf node may be appropriate.*)

val ts_lookahead_iterator_next : Ts_lookahead_iterator.t ptr -> bool
(** [ts_lookahead_iterator_next self]: Advance the lookahead iterator to the
    next symbol.

    This returns [true] if there is a new symbol and [false] otherwise.*)

val ts_lookahead_iterator_reset :
  Ts_lookahead_iterator.t ptr -> Ts_language.t ptr -> Ts_state_id.t -> bool
(** [ts_lookahead_iterator_reset self language state]: Reset the lookahead
    iterator.

    This returns [true] if the language was set successfully and [false]
    otherwise.*)

val ts_lookahead_iterator_reset_state :
  Ts_lookahead_iterator.t ptr -> Ts_state_id.t -> bool
(** [ts_lookahead_iterator_reset_state self state]: Reset the lookahead iterator
    to another state.

    This returns [true] if the iterator was reset to the given state and [false]
    otherwise.*)

val ts_node_child : Ts_node.t -> Unsigned.uint32 -> Ts_node.t
(** [ts_node_child self child_index]: Get the node's child at the given index,
    where zero represents the first child.*)

val ts_node_child_by_field_id : Ts_node.t -> Ts_field_id.t -> Ts_node.t
(** [ts_node_child_by_field_id self field_id]: Get the node's child with the
    given numerical field id.

    You can convert a field name to an id using the
    [[ts_language_field_id_for_name]] function.*)

val ts_node_child_by_field_name :
  Ts_node.t -> char ptr -> Unsigned.uint32 -> Ts_node.t
(** [ts_node_child_by_field_name self name name_length]: Get the node's child
    with the given field name.*)

val ts_node_child_count : Ts_node.t -> Unsigned.uint32
(** [ts_node_child_count self]: Get the node's number of children.*)

val ts_node_child_with_descendant : Ts_node.t -> Ts_node.t -> Ts_node.t
(** [ts_node_child_with_descendant self descendant]: Get the node that contains
    [descendant].

    Note that this can return [descendant] itself.*)

val ts_node_descendant_count : Ts_node.t -> Unsigned.uint32
(** [ts_node_descendant_count self]: Get the node's number of descendants,
    including one for the node itself.*)

val ts_node_descendant_for_byte_range :
  Ts_node.t -> Unsigned.uint32 -> Unsigned.uint32 -> Ts_node.t
(** [ts_node_descendant_for_byte_range self start end]: Get the smallest node
    within this node that spans the given range of bytes or (row, column)
    positions.*)

val ts_node_descendant_for_point_range :
  Ts_node.t -> Ts_point.t -> Ts_point.t -> Ts_node.t
(** [ts_node_descendant_for_point_range self start end]*)

val ts_node_edit : Ts_node.t ptr -> Ts_input_edit.t ptr -> unit
(** [ts_node_edit self edit]: Edit the node to keep it in-sync with source code
    that has been edited.

    This function is only rarely needed. When you edit a syntax tree with the
    [[ts_tree_edit]] function, all of the nodes that you retrieve from the tree
    afterward will already reflect the edit. You only need to use
    [[ts_node_edit]] when you have a [[TSNode]] instance that you want to keep
    and continue to use after an edit.

    The edit's [start_byte] must be less than or equal to its [old_end_byte],
    and its [start_point] must be less than or equal to its [old_end_point].*)

val ts_node_end_byte : Ts_node.t -> Unsigned.uint32
(** [ts_node_end_byte self]: Get the node's end byte.*)

val ts_node_end_point : Ts_node.t -> Ts_point.t
(** [ts_node_end_point self]: Get the node's end position in terms of rows and
    columns.*)

val ts_node_eq : Ts_node.t -> Ts_node.t -> bool
(** [ts_node_eq self other]: Check if two nodes are identical.*)

val ts_node_field_name_for_child : Ts_node.t -> Unsigned.uint32 -> char ptr
(** [ts_node_field_name_for_child self child_index]: Get the field name for
    node's child at the given index, where zero represents the first child.
    Returns NULL, if no field is found.*)

val ts_node_field_name_for_named_child :
  Ts_node.t -> Unsigned.uint32 -> char ptr
(** [ts_node_field_name_for_named_child self named_child_index]: Get the field
    name for node's named child at the given index, where zero represents the
    first named child. Returns NULL, if no field is found.*)

val ts_node_first_child_for_byte : Ts_node.t -> Unsigned.uint32 -> Ts_node.t
(** [ts_node_first_child_for_byte self byte]: Get the node's first child that
    contains or starts after the given byte offset.*)

val ts_node_first_named_child_for_byte :
  Ts_node.t -> Unsigned.uint32 -> Ts_node.t
(** [ts_node_first_named_child_for_byte self byte]: Get the node's first named
    child that contains or starts after the given byte offset.*)

val ts_node_grammar_symbol : Ts_node.t -> Ts_symbol.t
(** [ts_node_grammar_symbol self]: Get the node's type as a numerical id as it
    appears in the grammar ignoring aliases. This should be used in
    [[ts_language_next_state]] instead of [[ts_node_symbol]].*)

val ts_node_grammar_type : Ts_node.t -> char ptr
(** [ts_node_grammar_type self]: Get the node's type as it appears in the
    grammar ignoring aliases as a null-terminated string.*)

val ts_node_has_changes : Ts_node.t -> bool
(** [ts_node_has_changes self]: Check if a syntax node has been edited.*)

val ts_node_has_error : Ts_node.t -> bool
(** [ts_node_has_error self]: Check if the node is a syntax error or contains
    any syntax errors.*)

val ts_node_is_error : Ts_node.t -> bool
(** [ts_node_is_error self]: Check if the node is a syntax error.*)

val ts_node_is_extra : Ts_node.t -> bool
(** [ts_node_is_extra self]: Check if the node is *extra*. Extra nodes represent
    things like comments, which are not required the grammar, but can appear
    anywhere.*)

val ts_node_is_missing : Ts_node.t -> bool
(** [ts_node_is_missing self]: Check if the node is *missing*. Missing nodes are
    inserted by the parser in order to recover from certain kinds of syntax
    errors.*)

val ts_node_is_named : Ts_node.t -> bool
(** [ts_node_is_named self]: Check if the node is *named*. Named nodes
    correspond to named rules in the grammar, whereas *anonymous* nodes
    correspond to string literals in the grammar.*)

val ts_node_is_null : Ts_node.t -> bool
(** [ts_node_is_null self]: Check if the node is null. Functions like
    [[ts_node_child]] and [[ts_node_next_sibling]] will return a null node to
    indicate that no such node was found.*)

val ts_node_language : Ts_node.t -> Ts_language.t ptr
(** [ts_node_language self]: Get the node's language.*)

val ts_node_named_child : Ts_node.t -> Unsigned.uint32 -> Ts_node.t
(** [ts_node_named_child self child_index]: Get the node's *named* child at the
    given index.

    See also [[ts_node_is_named]].*)

val ts_node_named_child_count : Ts_node.t -> Unsigned.uint32
(** [ts_node_named_child_count self]: Get the node's number of *named* children.

    See also [[ts_node_is_named]].*)

val ts_node_named_descendant_for_byte_range :
  Ts_node.t -> Unsigned.uint32 -> Unsigned.uint32 -> Ts_node.t
(** [ts_node_named_descendant_for_byte_range self start end]: Get the smallest
    named node within this node that spans the given range of bytes or (row,
    column) positions.*)

val ts_node_named_descendant_for_point_range :
  Ts_node.t -> Ts_point.t -> Ts_point.t -> Ts_node.t
(** [ts_node_named_descendant_for_point_range self start end]*)

val ts_node_next_named_sibling : Ts_node.t -> Ts_node.t
(** [ts_node_next_named_sibling self]: Get the node's next / previous *named*
    sibling.*)

val ts_node_next_parse_state : Ts_node.t -> Ts_state_id.t
(** [ts_node_next_parse_state self]: Get the parse state after this node.*)

val ts_node_next_sibling : Ts_node.t -> Ts_node.t
(** [ts_node_next_sibling self]: Get the node's next / previous sibling.*)

val ts_node_parent : Ts_node.t -> Ts_node.t
(** [ts_node_parent self]: Get the node's immediate parent. Prefer
    [[ts_node_child_with_descendant]] for iterating over the node's ancestors.*)

val ts_node_parse_state : Ts_node.t -> Ts_state_id.t
(** [ts_node_parse_state self]: Get this node's parse state.*)

val ts_node_prev_named_sibling : Ts_node.t -> Ts_node.t
(** [ts_node_prev_named_sibling self]*)

val ts_node_prev_sibling : Ts_node.t -> Ts_node.t
(** [ts_node_prev_sibling self]*)

val ts_node_start_byte : Ts_node.t -> Unsigned.uint32
(** [ts_node_start_byte self]: Get the node's start byte.*)

val ts_node_start_point : Ts_node.t -> Ts_point.t
(** [ts_node_start_point self]: Get the node's start position in terms of rows
    and columns.*)

val ts_node_string : Ts_node.t -> char ptr
(** [ts_node_string self]: Get an S-expression representing the node as a
    string.

    This string is allocated with [malloc] and the caller is responsible for
    freeing it using [free].*)

val ts_node_symbol : Ts_node.t -> Ts_symbol.t
(** [ts_node_symbol self]: Get the node's type as a numerical id.*)

val ts_node_type : Ts_node.t -> char ptr
(** [ts_node_type self]: Get the node's type as a null-terminated string.*)

val ts_parser_delete : Ts_parser.t ptr -> unit
(** [ts_parser_delete self]: Delete the parser, freeing all of the memory that
    it used.*)

val ts_parser_included_ranges :
  Ts_parser.t ptr -> Unsigned.uint32 ptr -> Ts_range.t ptr
(** [ts_parser_included_ranges self count]: Get the ranges of text that the
    parser will include when parsing.

    The returned pointer is owned by the parser. The caller should not free it
    or write to it. The length of the array will be written to the given [count]
    pointer.*)

val ts_parser_language : Ts_parser.t ptr -> Ts_language.t ptr
(** [ts_parser_language self]: Get the parser's current language.*)

val ts_parser_logger : Ts_parser.t ptr -> Ts_logger.t
(** [ts_parser_logger self]: Get the parser's current logger.*)

val ts_parser_new : unit -> Ts_parser.t ptr
(** [ts_parser_new param_0]: Create a new parser.*)

val ts_parser_parse :
  Ts_parser.t ptr -> Ts_tree.t ptr -> Ts_input.t -> Ts_tree.t ptr
(** [ts_parser_parse self old_tree input]: Use the parser to parse some source
    code and create a syntax tree.

    If you are parsing this document for the first time, pass [NULL] for the
    [old_tree] parameter. Otherwise, if you have already parsed an earlier
    version of this document and the document has since been edited, pass the
    previous syntax tree so that the unchanged parts of it can be reused. This
    will save time and memory. For this to work correctly, you must have already
    edited the old syntax tree using the [[ts_tree_edit]] function in a way that
    exactly matches the source code changes.

    The [[TSInput]] parameter lets you specify how to read the text. It has the
    following three fields: 1. [[read]]: A function to retrieve a chunk of text
    at a given byte offset and (row, column) position. The function should
    return a pointer to the text and write its length to the [[bytes_read]]
    pointer. The parser does not take ownership of this buffer; it just borrows
    it until it has finished reading it. The function should write a zero value
    to the [[bytes_read]] pointer to indicate the end of the document. 2.
    [[payload]]: An arbitrary pointer that will be passed to each invocation of
    the [[read]] function. 3. [[encoding]]: An indication of how the text is
    encoded. Either [TSInputEncodingUTF8] or [TSInputEncodingUTF16].

    This function returns a syntax tree on success, and [NULL] on failure. There
    are four possible reasons for failure: 1. The parser does not have a
    language assigned. Check for this using the [[ts_parser_language]] function.
    2. Parsing was cancelled due to the progress callback returning true. This
    callback is passed in [[ts_parser_parse_with_options]] inside the
    [[TSParseOptions]] struct.

    [[read]]: TSInput::read [[payload]]: TSInput::payload [[encoding]]:
    TSInput::encoding [[bytes_read]]: TSInput::read*)

val ts_parser_parse_string :
  Ts_parser.t ptr ->
  Ts_tree.t ptr ->
  char ptr ->
  Unsigned.uint32 ->
  Ts_tree.t ptr
(** [ts_parser_parse_string self old_tree string length]: Use the parser to
    parse some source code stored in one contiguous buffer. The first two
    parameters are the same as in the [[ts_parser_parse]] function above. The
    second two parameters indicate the location of the buffer and its length in
    bytes.*)

val ts_parser_parse_string_encoding :
  Ts_parser.t ptr ->
  Ts_tree.t ptr ->
  char ptr ->
  Unsigned.uint32 ->
  Ts_input_encoding.t ->
  Ts_tree.t ptr
(** [ts_parser_parse_string_encoding self old_tree string length encoding]: Use
    the parser to parse some source code stored in one contiguous buffer with a
    given encoding. The first four parameters work the same as in the
    [[ts_parser_parse_string]] method above. The final parameter indicates
    whether the text is encoded as UTF8 or UTF16.*)

val ts_parser_parse_with_options :
  Ts_parser.t ptr ->
  Ts_tree.t ptr ->
  Ts_input.t ->
  Ts_parse_options.t ->
  Ts_tree.t ptr
(** [ts_parser_parse_with_options self old_tree input parse_options]: Use the
    parser to parse some source code and create a syntax tree, with some
    options.

    See [[ts_parser_parse]] for more details.

    See [[TSParseOptions]] for more details on the options.*)

val ts_parser_print_dot_graphs : Ts_parser.t ptr -> int -> unit
(** [ts_parser_print_dot_graphs self fd]: Set the file descriptor to which the
    parser should write debugging graphs during parsing. The graphs are
    formatted in the DOT language. You may want to pipe these graphs directly to
    a [dot(1)] process in order to generate SVG output. You can turn off this
    logging by passing a negative number.*)

val ts_parser_reset : Ts_parser.t ptr -> unit
(** [ts_parser_reset self]: Instruct the parser to start the next parse from the
    beginning.

    If the parser previously failed because of the progress callback, then by
    default, it will resume where it left off on the next call to
    [[ts_parser_parse]] or other parsing functions. If you don't want to resume,
    and instead intend to use this parser to parse some other document, you must
    call [[ts_parser_reset]] first.*)

val ts_parser_set_included_ranges :
  Ts_parser.t ptr -> Ts_range.t ptr -> Unsigned.uint32 -> bool
(** [ts_parser_set_included_ranges self ranges count]: Set the ranges of text
    that the parser should include when parsing.

    By default, the parser will always include entire documents. This function
    allows you to parse only a *portion* of a document but still return a syntax
    tree whose ranges match up with the document as a whole. You can also pass
    multiple disjoint ranges.

    The second and third parameters specify the location and length of an array
    of ranges. The parser does *not* take ownership of these ranges; it copies
    the data, so it doesn't matter how these ranges are allocated.

    If [count] is zero, then the entire document will be parsed. Otherwise, the
    given ranges must be ordered from earliest to latest in the document, and
    they must not overlap. That is, the following must hold for all:

    [i < count - 1]: [ranges[i].end_byte <= ranges[i + 1].start_byte]

    If this requirement is not satisfied, the operation will fail, the ranges
    will not be assigned, and this function will return [false]. On success,
    this function returns [true]*)

val ts_parser_set_language : Ts_parser.t ptr -> Ts_language.t ptr -> bool
(** [ts_parser_set_language self language]: Set the language that the parser
    should use for parsing.

    Returns a boolean indicating whether or not the language was successfully
    assigned. True means assignment succeeded. False means there was a version
    mismatch: the language was generated with an incompatible version of the
    Tree-sitter CLI. Check the language's ABI version using
    [[ts_language_abi_version]] and compare it to this library's
    [[TREE_SITTER_LANGUAGE_VERSION]] and
    [[TREE_SITTER_MIN_COMPATIBLE_LANGUAGE_VERSION]] constants.*)

val ts_parser_set_logger : Ts_parser.t ptr -> Ts_logger.t -> unit
(** [ts_parser_set_logger self logger]: Set the logger that a parser should use
    during parsing.

    The parser does not take ownership over the logger payload. If a logger was
    previously assigned, the caller is responsible for releasing any memory
    owned by the previous logger.*)

val ts_point_edit :
  Ts_point.t ptr -> Unsigned.uint32 ptr -> Ts_input_edit.t ptr -> unit
(** [ts_point_edit point point_byte edit]: Edit a point to keep it in-sync with
    source code that has been edited.

    This function updates a single point's byte offset and row/column position
    based on an edit operation. This is useful for editing points without
    requiring a tree or node instance.

    The edit's [start_byte] must be less than or equal to its [old_end_byte],
    and its [start_point] must be less than or equal to its [old_end_point].*)

val ts_query_capture_count : Ts_query.t ptr -> Unsigned.uint32
(** [ts_query_capture_count self]*)

val ts_query_capture_name_for_id :
  Ts_query.t ptr -> Unsigned.uint32 -> Unsigned.uint32 ptr -> char ptr
(** [ts_query_capture_name_for_id self index length]: Get the name and length of
    one of the query's captures, or one of the query's string literals. Each
    capture and string is associated with a numeric id based on the order that
    it appeared in the query's source.*)

val ts_query_capture_quantifier_for_id :
  Ts_query.t ptr -> Unsigned.uint32 -> Unsigned.uint32 -> Ts_quantifier.t
(** [ts_query_capture_quantifier_for_id self pattern_index capture_index]: Get
    the quantifier of the query's captures. Each capture is * associated with a
    numeric id based on the order that it appeared in the query's source.*)

val ts_query_cursor_delete : Ts_query_cursor.t ptr -> unit
(** [ts_query_cursor_delete self]: Delete a query cursor, freeing all of the
    memory that it used.*)

val ts_query_cursor_did_exceed_match_limit : Ts_query_cursor.t ptr -> bool
(** [ts_query_cursor_did_exceed_match_limit self]: Manage the maximum number of
    in-progress matches allowed by this query cursor.

    Query cursors have an optional maximum capacity for storing lists of
    in-progress captures. If this capacity is exceeded, then the
    earliest-starting match will silently be dropped to make room for further
    matches. This maximum capacity is optional — by default, query cursors allow
    any number of pending matches, dynamically allocating new space for them as
    needed as the query is executed.*)

val ts_query_cursor_exec :
  Ts_query_cursor.t ptr -> Ts_query.t ptr -> Ts_node.t -> unit
(** [ts_query_cursor_exec self query node]: Start running a given query on a
    given node.*)

val ts_query_cursor_exec_with_options :
  Ts_query_cursor.t ptr ->
  Ts_query.t ptr ->
  Ts_node.t ->
  Ts_query_cursor_options.t ptr ->
  unit
(** [ts_query_cursor_exec_with_options self query node query_options]: Start
    running a given query on a given node, with some options.*)

val ts_query_cursor_match_limit : Ts_query_cursor.t ptr -> Unsigned.uint32
(** [ts_query_cursor_match_limit self]*)

val ts_query_cursor_new : unit -> Ts_query_cursor.t ptr
(** [ts_query_cursor_new param_0]: Create a new cursor for executing a given
    query.

    The cursor stores the state that is needed to iteratively search for
    matches. To use the query cursor, first call [[ts_query_cursor_exec]] to
    start running a given query on a given syntax node. Then, there are two
    options for consuming the results of the query: 1. Repeatedly call
    [[ts_query_cursor_next_match]] to iterate over all of the *matches* in the
    order that they were found. Each match contains the index of the pattern
    that matched, and an array of captures. Because multiple patterns can match
    the same set of nodes, one match may contain captures that appear *before*
    some of the captures from a previous match. 2. Repeatedly call
    [[ts_query_cursor_next_capture]] to iterate over all of the individual
    *captures* in the order that they appear. This is useful if don't care about
    which pattern matched, and just want a single ordered sequence of captures.

    If you don't care about consuming all of the results, you can stop calling
    [[ts_query_cursor_next_match]] or [[ts_query_cursor_next_capture]] at any
    point. You can then start executing another query on another node by calling
    [[ts_query_cursor_exec]] again.*)

val ts_query_cursor_next_capture :
  Ts_query_cursor.t ptr -> Ts_query_match.t ptr -> Unsigned.uint32 ptr -> bool
(** [ts_query_cursor_next_capture self match capture_index]: Advance to the next
    capture of the currently running query.

    If there is a capture, write its match to [*match] and its index within the
    match's capture list to [*capture_index]. Otherwise, return [false].*)

val ts_query_cursor_next_match :
  Ts_query_cursor.t ptr -> Ts_query_match.t ptr -> bool
(** [ts_query_cursor_next_match self match]: Advance to the next match of the
    currently running query.

    If there is a match, write it to [*match] and return [true]. Otherwise,
    return [false].*)

val ts_query_cursor_remove_match :
  Ts_query_cursor.t ptr -> Unsigned.uint32 -> unit
(** [ts_query_cursor_remove_match self match_id]*)

val ts_query_cursor_set_byte_range :
  Ts_query_cursor.t ptr -> Unsigned.uint32 -> Unsigned.uint32 -> bool
(** [ts_query_cursor_set_byte_range self start_byte end_byte]: Set the range of
    bytes in which the query will be executed.

    The query cursor will return matches that intersect with the given point
    range. This means that a match may be returned even if some of its captures
    fall outside the specified range, as long as at least part of the match
    overlaps with the range.

    For example, if a query pattern matches a node that spans a larger area than
    the specified range, but part of that node intersects with the range, the
    entire match will be returned.

    This will return [false] if the start byte is greater than the end byte,
    otherwise it will return [true].*)

val ts_query_cursor_set_containing_byte_range :
  Ts_query_cursor.t ptr -> Unsigned.uint32 -> Unsigned.uint32 -> bool
(** [ts_query_cursor_set_containing_byte_range self start_byte end_byte]: Set
    the byte range within which all matches must be fully contained.

    Set the range of bytes in which matches will be searched for. In contrast to
    [ts_query_cursor_set_byte_range], this will restrict the query cursor to
    only return matches where _all_ nodes are _fully_ contained within the given
    range. Both functions can be used together, e.g. to search for any matches
    that intersect line 5000, as long as they are fully contained within lines
    4500-5500*)

val ts_query_cursor_set_containing_point_range :
  Ts_query_cursor.t ptr -> Ts_point.t -> Ts_point.t -> bool
(** [ts_query_cursor_set_containing_point_range self start_point end_point]: Set
    the point range within which all matches must be fully contained.

    Set the range of bytes in which matches will be searched for. In contrast to
    [ts_query_cursor_set_point_range], this will restrict the query cursor to
    only return matches where _all_ nodes are _fully_ contained within the given
    range. Both functions can be used together, e.g. to search for any matches
    that intersect line 5000, as long as they are fully contained within lines
    4500-5500*)

val ts_query_cursor_set_match_limit :
  Ts_query_cursor.t ptr -> Unsigned.uint32 -> unit
(** [ts_query_cursor_set_match_limit self limit]*)

val ts_query_cursor_set_max_start_depth :
  Ts_query_cursor.t ptr -> Unsigned.uint32 -> unit
(** [ts_query_cursor_set_max_start_depth self max_start_depth]: Set the maximum
    start depth for a query cursor.

    This prevents cursors from exploring children nodes at a certain depth. Note
    if a pattern includes many children, then they will still be checked.

    The zero max start depth value can be used as a special behavior and it
    helps to destructure a subtree by staying on a node and using captures for
    interested parts. Note that the zero max start depth only limit a search
    depth for a pattern's root node but other nodes that are parts of the
    pattern may be searched at any depth what defined by the pattern structure.

    Set to [UINT32_MAX] to remove the maximum start depth.*)

val ts_query_cursor_set_point_range :
  Ts_query_cursor.t ptr -> Ts_point.t -> Ts_point.t -> bool
(** [ts_query_cursor_set_point_range self start_point end_point]: Set the range
    of (row, column) positions in which the query will be executed.

    The query cursor will return matches that intersect with the given point
    range. This means that a match may be returned even if some of its captures
    fall outside the specified range, as long as at least part of the match
    overlaps with the range.

    For example, if a query pattern matches a node that spans a larger area than
    the specified range, but part of that node intersects with the range, the
    entire match will be returned.

    This will return [false] if the start point is greater than the end point,
    otherwise it will return [true].*)

val ts_query_delete : Ts_query.t ptr -> unit
(** [ts_query_delete self]: Delete a query, freeing all of the memory that it
    used.*)

val ts_query_disable_capture :
  Ts_query.t ptr -> char ptr -> Unsigned.uint32 -> unit
(** [ts_query_disable_capture self name length]: Disable a certain capture
    within a query.

    This prevents the capture from being returned in matches, and also avoids
    any resource usage associated with recording the capture. Currently, there
    is no way to undo this.*)

val ts_query_disable_pattern : Ts_query.t ptr -> Unsigned.uint32 -> unit
(** [ts_query_disable_pattern self pattern_index]: Disable a certain pattern
    within a query.

    This prevents the pattern from matching and removes most of the overhead
    associated with the pattern. Currently, there is no way to undo this.*)

val ts_query_end_byte_for_pattern :
  Ts_query.t ptr -> Unsigned.uint32 -> Unsigned.uint32
(** [ts_query_end_byte_for_pattern self pattern_index]: Get the byte offset
    where the given pattern ends in the query's source.

    This can be useful when combining queries by concatenating their source code
    strings.*)

val ts_query_is_pattern_guaranteed_at_step :
  Ts_query.t ptr -> Unsigned.uint32 -> bool
(** [ts_query_is_pattern_guaranteed_at_step self byte_offset]*)

val ts_query_is_pattern_non_local : Ts_query.t ptr -> Unsigned.uint32 -> bool
(** [ts_query_is_pattern_non_local self pattern_index]*)

val ts_query_is_pattern_rooted : Ts_query.t ptr -> Unsigned.uint32 -> bool
(** [ts_query_is_pattern_rooted self pattern_index]*)

val ts_query_new :
  Ts_language.t ptr ->
  char ptr ->
  Unsigned.uint32 ->
  Unsigned.uint32 ptr ->
  Ts_query_error.t ptr ->
  Ts_query.t ptr
(** [ts_query_new language source source_len error_offset error_type]: Create a
    new query from a string containing one or more S-expression patterns. The
    query is associated with a particular language, and can only be run on
    syntax nodes parsed with that language.

    If all of the given patterns are valid, this returns a [[TSQuery]]. If a
    pattern is invalid, this returns [NULL], and provides two pieces of
    information about the problem: 1. The byte offset of the error is written to
    the [error_offset] parameter. 2. The type of error is written to the
    [error_type] parameter.*)

val ts_query_pattern_count : Ts_query.t ptr -> Unsigned.uint32
(** [ts_query_pattern_count self]: Get the number of patterns, captures, or
    string literals in the query.*)

val ts_query_predicates_for_pattern :
  Ts_query.t ptr ->
  Unsigned.uint32 ->
  Unsigned.uint32 ptr ->
  Ts_query_predicate_step.t ptr
(** [ts_query_predicates_for_pattern self pattern_index step_count]: Get all of
    the predicates for the given pattern in the query.

    The predicates are represented as a single array of steps. There are three
    types of steps in this array, which correspond to the three legal values for
    the [type] field:
    - [TSQueryPredicateStepTypeCapture] - Steps with this type represent names
      of captures. Their [value_id] can be used with the
      [[ts_query_capture_name_for_id]] function to obtain the name of the
      capture.
    - [TSQueryPredicateStepTypeString] - Steps with this type represent literal
      strings. Their [value_id] can be used with the
      [[ts_query_string_value_for_id]] function to obtain their string value.
    - [TSQueryPredicateStepTypeDone] - Steps with this type are *sentinels* that
      represent the end of an individual predicate. If a pattern has two
      predicates, then there will be two steps with this [type] in the array.*)

val ts_query_start_byte_for_pattern :
  Ts_query.t ptr -> Unsigned.uint32 -> Unsigned.uint32
(** [ts_query_start_byte_for_pattern self pattern_index]: Get the byte offset
    where the given pattern starts in the query's source.

    This can be useful when combining queries by concatenating their source code
    strings.*)

val ts_query_string_count : Ts_query.t ptr -> Unsigned.uint32
(** [ts_query_string_count self]*)

val ts_query_string_value_for_id :
  Ts_query.t ptr -> Unsigned.uint32 -> Unsigned.uint32 ptr -> char ptr
(** [ts_query_string_value_for_id self index length]*)

val ts_range_edit : Ts_range.t ptr -> Ts_input_edit.t ptr -> unit
(** [ts_range_edit range edit]: Edit a range to keep it in-sync with source code
    that has been edited.

    This function updates a range's start and end positions based on an edit
    operation. This is useful for editing ranges without requiring a tree or
    node instance.

    The edit's [start_byte] must be less than or equal to its [old_end_byte],
    and its [start_point] must be less than or equal to its [old_end_point].*)

val ts_set_allocator :
  Function_pointer_1053.t ->
  Function_pointer_1056.t ->
  Function_pointer_1060.t ->
  Function_pointer_1063.t ->
  unit
(** [ts_set_allocator new_malloc new_calloc new_realloc new_free]: Set the
    allocation functions used by the library.

    By default, Tree-sitter uses the standard libc allocation functions, but
    aborts the process when an allocation fails. This function lets you supply
    alternative allocation functions at runtime.

    If you pass [NULL] for any parameter, Tree-sitter will switch back to its
    default implementation of that function.

    If you call this function after the library has already been used, then you
    must ensure that either: 1. All the existing objects have been freed. 2. The
    new allocator shares its state with the old one, so it is capable of freeing
    memory that was allocated by the old allocator.*)

val ts_tree_copy : Ts_tree.t ptr -> Ts_tree.t ptr
(** [ts_tree_copy self]: Create a shallow copy of the syntax tree. This is very
    fast.

    You need to copy a syntax tree in order to use it on more than one thread at
    a time, as syntax trees are not thread safe.*)

val ts_tree_cursor_copy : Ts_tree_cursor.t ptr -> Ts_tree_cursor.t
(** [ts_tree_cursor_copy cursor]*)

val ts_tree_cursor_current_depth : Ts_tree_cursor.t ptr -> Unsigned.uint32
(** [ts_tree_cursor_current_depth self]: Get the depth of the cursor's current
    node relative to the original node that the cursor was constructed with.*)

val ts_tree_cursor_current_descendant_index :
  Ts_tree_cursor.t ptr -> Unsigned.uint32
(** [ts_tree_cursor_current_descendant_index self]: Get the index of the
    cursor's current node out of all of the descendants of the original node
    that the cursor was constructed with.*)

val ts_tree_cursor_current_field_id : Ts_tree_cursor.t ptr -> Ts_field_id.t
(** [ts_tree_cursor_current_field_id self]: Get the field id of the tree
    cursor's current node.

    This returns zero if the current node doesn't have a field. See also
    [[ts_node_child_by_field_id]], [[ts_language_field_id_for_name]].*)

val ts_tree_cursor_current_field_name : Ts_tree_cursor.t ptr -> char ptr
(** [ts_tree_cursor_current_field_name self]: Get the field name of the tree
    cursor's current node.

    This returns [NULL] if the current node doesn't have a field. See also
    [[ts_node_child_by_field_name]].*)

val ts_tree_cursor_current_node : Ts_tree_cursor.t ptr -> Ts_node.t
(** [ts_tree_cursor_current_node self]: Get the tree cursor's current node.*)

val ts_tree_cursor_delete : Ts_tree_cursor.t ptr -> unit
(** [ts_tree_cursor_delete self]: Delete a tree cursor, freeing all of the
    memory that it used.*)

val ts_tree_cursor_goto_descendant :
  Ts_tree_cursor.t ptr -> Unsigned.uint32 -> unit
(** [ts_tree_cursor_goto_descendant self goal_descendant_index]: Move the cursor
    to the node that is the nth descendant of the original node that the cursor
    was constructed with, where zero represents the original node itself.*)

val ts_tree_cursor_goto_first_child : Ts_tree_cursor.t ptr -> bool
(** [ts_tree_cursor_goto_first_child self]: Move the cursor to the first child
    of its current node.

    This returns [true] if the cursor successfully moved, and returns [false] if
    there were no children.*)

val ts_tree_cursor_goto_first_child_for_byte :
  Ts_tree_cursor.t ptr -> Unsigned.uint32 -> int64
(** [ts_tree_cursor_goto_first_child_for_byte self goal_byte]: Move the cursor
    to the first child of its current node that contains or starts after the
    given byte offset or point.

    This returns the index of the child node if one was found, and returns -1 if
    no such child was found.*)

val ts_tree_cursor_goto_first_child_for_point :
  Ts_tree_cursor.t ptr -> Ts_point.t -> int64
(** [ts_tree_cursor_goto_first_child_for_point self goal_point]*)

val ts_tree_cursor_goto_last_child : Ts_tree_cursor.t ptr -> bool
(** [ts_tree_cursor_goto_last_child self]: Move the cursor to the last child of
    its current node.

    This returns [true] if the cursor successfully moved, and returns [false] if
    there were no children.

    Note that this function may be slower than
    [[ts_tree_cursor_goto_first_child]] because it needs to iterate through all
    the children to compute the child's position.*)

val ts_tree_cursor_goto_next_sibling : Ts_tree_cursor.t ptr -> bool
(** [ts_tree_cursor_goto_next_sibling self]: Move the cursor to the next sibling
    of its current node.

    This returns [true] if the cursor successfully moved, and returns [false] if
    there was no next sibling node.

    Note that the node the cursor was constructed with is considered the root of
    the cursor, and the cursor cannot walk outside this node.*)

val ts_tree_cursor_goto_parent : Ts_tree_cursor.t ptr -> bool
(** [ts_tree_cursor_goto_parent self]: Move the cursor to the parent of its
    current node.

    This returns [true] if the cursor successfully moved, and returns [false] if
    there was no parent node (the cursor was already on the root node).

    Note that the node the cursor was constructed with is considered the root of
    the cursor, and the cursor cannot walk outside this node.*)

val ts_tree_cursor_goto_previous_sibling : Ts_tree_cursor.t ptr -> bool
(** [ts_tree_cursor_goto_previous_sibling self]: Move the cursor to the previous
    sibling of its current node.

    This returns [true] if the cursor successfully moved, and returns [false] if
    there was no previous sibling node.

    Note, that this function may be slower than
    [[ts_tree_cursor_goto_next_sibling]] due to how node positions are stored.
    In the worst case, this will need to iterate through all the children up to
    the previous sibling node to recalculate its position. Also note that the
    node the cursor was constructed with is considered the root of the cursor,
    and the cursor cannot walk outside this node.*)

val ts_tree_cursor_new : Ts_node.t -> Ts_tree_cursor.t
(** [ts_tree_cursor_new node]: Create a new tree cursor starting from the given
    node.

    A tree cursor allows you to walk a syntax tree more efficiently than is
    possible using the [[TSNode]] functions. It is a mutable object that is
    always on a certain syntax node, and can be moved imperatively to different
    nodes.

    Note that the given node is considered the root of the cursor, and the
    cursor cannot walk outside this node.*)

val ts_tree_cursor_reset : Ts_tree_cursor.t ptr -> Ts_node.t -> unit
(** [ts_tree_cursor_reset self node]: Re-initialize a tree cursor to start at
    the original node that the cursor was constructed with.*)

val ts_tree_cursor_reset_to :
  Ts_tree_cursor.t ptr -> Ts_tree_cursor.t ptr -> unit
(** [ts_tree_cursor_reset_to dst src]: Re-initialize a tree cursor to the same
    position as another cursor.

    Unlike [[ts_tree_cursor_reset]], this will not lose parent information and
    allows reusing already created cursors.*)

val ts_tree_delete : Ts_tree.t ptr -> unit
(** [ts_tree_delete self]: Delete the syntax tree, freeing all of the memory
    that it used.*)

val ts_tree_edit : Ts_tree.t ptr -> Ts_input_edit.t ptr -> unit
(** [ts_tree_edit self edit]: Edit the syntax tree to keep it in sync with
    source code that has been edited.

    You must describe the edit both in terms of byte offsets and in terms of
    (row, column) coordinates.

    The edit's [start_byte] must be less than or equal to its [old_end_byte],
    and its [start_point] must be less than or equal to its [old_end_point].*)

val ts_tree_get_changed_ranges :
  Ts_tree.t ptr -> Ts_tree.t ptr -> Unsigned.uint32 ptr -> Ts_range.t ptr
(** [ts_tree_get_changed_ranges old_tree new_tree length]: Compare an old edited
    syntax tree to a new syntax tree representing the same document, returning
    an array of ranges whose syntactic structure has changed.

    For this to work correctly, the old syntax tree must have been edited such
    that its ranges match up to the new tree. Generally, you'll want to call
    this function right after calling one of the [[ts_parser_parse]] functions.
    You need to pass the old tree that was passed to parse, as well as the new
    tree that was returned from that function.

    The returned ranges indicate areas where the hierarchical structure of
    syntax nodes (from root to leaf) has changed between the old and new trees.
    Characters outside these ranges have identical ancestor nodes in both trees.

    Note that the returned ranges may be slightly larger than the exact changed
    areas, but Tree-sitter attempts to make them as small as possible.

    The returned array is allocated using [malloc] and the caller is responsible
    for freeing it using [free]. The length of the array will be written to the
    given [length] pointer.*)

val ts_tree_included_ranges :
  Ts_tree.t ptr -> Unsigned.uint32 ptr -> Ts_range.t ptr
(** [ts_tree_included_ranges self length]: Get the array of included ranges that
    was used to parse the syntax tree.

    The returned pointer must be freed by the caller.*)

val ts_tree_language : Ts_tree.t ptr -> Ts_language.t ptr
(** [ts_tree_language self]: Get the language that was used to parse the syntax
    tree.*)

val ts_tree_print_dot_graph : Ts_tree.t ptr -> int -> unit
(** [ts_tree_print_dot_graph self file_descriptor]: Write a DOT graph describing
    the syntax tree to the given file.*)

val ts_tree_root_node : Ts_tree.t ptr -> Ts_node.t
(** [ts_tree_root_node self]: Get the root node of the syntax tree.*)

val ts_tree_root_node_with_offset :
  Ts_tree.t ptr -> Unsigned.uint32 -> Ts_point.t -> Ts_node.t
(** [ts_tree_root_node_with_offset self offset_bytes offset_extent]: Get the
    root node of the syntax tree, but with its position shifted forward by the
    given offset.*)

(** {2 Constants} *)

include module type of Bindomando_C.Constants
(** @inline *)

val tree_sitter_language_version : int
(** The latest ABI version that is supported by the current version of the
    library. When Languages are generated by the Tree-sitter CLI, they are
    assigned an ABI version number that corresponds to the current CLI version.
    The Tree-sitter library is generally backwards-compatible with languages
    generated using older CLI versions, but is not forwards-compatible. *)

val tree_sitter_min_compatible_language_version : int
(** The earliest ABI version that is supported by the current version of the
    library. *)

val ts_input_encoding_utf8 : int64
(** Enumeration value [TSInputEncodingUTF8] *)

val ts_input_encoding_utf16_le : int64
(** Enumeration value [TSInputEncodingUTF16LE] *)

val ts_input_encoding_utf16_be : int64
(** Enumeration value [TSInputEncodingUTF16BE] *)

val ts_input_encoding_custom : int64
(** Enumeration value [TSInputEncodingCustom] *)

val ts_symbol_type_regular : int64
(** Enumeration value [TSSymbolTypeRegular] *)

val ts_symbol_type_anonymous : int64
(** Enumeration value [TSSymbolTypeAnonymous] *)

val ts_symbol_type_supertype : int64
(** Enumeration value [TSSymbolTypeSupertype] *)

val ts_symbol_type_auxiliary : int64
(** Enumeration value [TSSymbolTypeAuxiliary] *)

val ts_log_type_parse : int64
(** Enumeration value [TSLogTypeParse] *)

val ts_log_type_lex : int64
(** Enumeration value [TSLogTypeLex] *)

val ts_quantifier_zero : int64
(** Enumeration value [TSQuantifierZero] *)

val ts_quantifier_zero_or_one : int64
(** Enumeration value [TSQuantifierZeroOrOne] *)

val ts_quantifier_zero_or_more : int64
(** Enumeration value [TSQuantifierZeroOrMore] *)

val ts_quantifier_one : int64
(** Enumeration value [TSQuantifierOne] *)

val ts_quantifier_one_or_more : int64
(** Enumeration value [TSQuantifierOneOrMore] *)

val ts_query_predicate_step_type_done : int64
(** Enumeration value [TSQueryPredicateStepTypeDone] *)

val ts_query_predicate_step_type_capture : int64
(** Enumeration value [TSQueryPredicateStepTypeCapture] *)

val ts_query_predicate_step_type_string : int64
(** Enumeration value [TSQueryPredicateStepTypeString] *)

val ts_query_error_none : int64
(** Enumeration value [TSQueryErrorNone] *)

val ts_query_error_syntax : int64
(** Enumeration value [TSQueryErrorSyntax] *)

val ts_query_error_node_type : int64
(** Enumeration value [TSQueryErrorNodeType] *)

val ts_query_error_field : int64
(** Enumeration value [TSQueryErrorField] *)

val ts_query_error_capture : int64
(** Enumeration value [TSQueryErrorCapture] *)

val ts_query_error_structure : int64
(** Enumeration value [TSQueryErrorStructure] *)

val ts_query_error_language : int64
(** Enumeration value [TSQueryErrorLanguage] *)
