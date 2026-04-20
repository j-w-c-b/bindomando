[@@@warning "-33"]

open Ctypes

(**/**)

module Bindomando_C = Bindomando_C

let keepalive a = ignore (Sys.opaque_identity a)

(**/**)

open struct
  module F = Ctypes
end

open Bindomando_C.Types

(** OCaml Bindings for Struct [TSLanguage] *)
module Struct_ts_language = struct
  type t = Struct_ts_language.t

  let t : t structure typ = Struct_ts_language.t

  module Field_types = struct end
end

(** OCaml Bindings for Struct [TSParser] *)
module Struct_ts_parser = struct
  type t = Struct_ts_parser.t

  let t : t structure typ = Struct_ts_parser.t

  module Field_types = struct end
end

(** OCaml Bindings for Struct [TSTree] *)
module Struct_ts_tree = struct
  type t = Struct_ts_tree.t

  let t : t structure typ = Struct_ts_tree.t

  module Field_types = struct end
end

(** OCaml Bindings for Struct [TSQuery] *)
module Struct_ts_query = struct
  type t = Struct_ts_query.t

  let t : t structure typ = Struct_ts_query.t

  module Field_types = struct end
end

(** OCaml Bindings for Struct [TSQueryCursor] *)
module Struct_ts_query_cursor = struct
  type t = Struct_ts_query_cursor.t

  let t : t structure typ = Struct_ts_query_cursor.t

  module Field_types = struct end
end

(** OCaml Bindings for Struct [TSLookaheadIterator] *)
module Struct_ts_lookahead_iterator = struct
  type t = Struct_ts_lookahead_iterator.t

  let t : t structure typ = Struct_ts_lookahead_iterator.t

  module Field_types = struct end
end

(** OCaml Bindings for Enum [TSInputEncoding] *)
module Enum_ts_input_encoding = struct
  include Enum_ts_input_encoding
end

(** OCaml Bindings for Enum [TSSymbolType] *)
module Enum_ts_symbol_type = struct
  include Enum_ts_symbol_type
end

(** OCaml Bindings for Struct [TSPoint] *)
module Struct_ts_point = struct
  type t = Struct_ts_point.t

  let t : t structure typ = Struct_ts_point.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_point.Fields
    (** @inline *)
  end

  let make row column =
    let this = make t in
    setf this Fields.row row;
    setf this Fields.column column;
    this

  module Get = struct
    let row this = getf this Fields.row
    let column this = getf this Fields.column
  end

  module Set = struct
    let row this value = setf this Fields.row value
    let column this value = setf this Fields.column value
  end
end

(** OCaml Bindings for Struct [TSRange] *)
module Struct_ts_range = struct
  type t = Struct_ts_range.t

  let t : t structure typ = Struct_ts_range.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_range.Fields
    (** @inline *)
  end

  let make start_point end_point start_byte end_byte =
    let this = make t in
    setf this Fields.start_point start_point;
    setf this Fields.end_point end_point;
    setf this Fields.start_byte start_byte;
    setf this Fields.end_byte end_byte;
    this

  module Get = struct
    let start_point this = getf this Fields.start_point
    let end_point this = getf this Fields.end_point
    let start_byte this = getf this Fields.start_byte
    let end_byte this = getf this Fields.end_byte
  end

  module Set = struct
    let start_point this value = setf this Fields.start_point value
    let end_point this value = setf this Fields.end_point value
    let start_byte this value = setf this Fields.start_byte value
    let end_byte this value = setf this Fields.end_byte value
  end
end

(** OCaml Bindings for Struct [TSInput] *)
module Struct_ts_input = struct
  type t = Struct_ts_input.t

  let t : t structure typ = Struct_ts_input.t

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
    include Struct_ts_input.Fields
    (** @inline *)
  end

  let make payload read encoding decode =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.read read;
    setf this Fields.encoding encoding;
    setf this Fields.decode decode;
    Gc.finalise_last (fun () -> keepalive (payload, read, decode)) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let read this = getf this Fields.read
    let encoding this = getf this Fields.encoding
    let decode this = getf this Fields.decode
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let read this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.read value

    let encoding this value = setf this Fields.encoding value

    let decode this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.decode value
  end
end

(** OCaml Bindings for Struct [TSParseState] *)
module Struct_ts_parse_state = struct
  type t = Struct_ts_parse_state.t

  let t : t structure typ = Struct_ts_parse_state.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_parse_state.Fields
    (** @inline *)
  end

  let make payload current_byte_offset has_error =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.current_byte_offset current_byte_offset;
    setf this Fields.has_error has_error;
    Gc.finalise_last (fun () -> keepalive payload) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let current_byte_offset this = getf this Fields.current_byte_offset
    let has_error this = getf this Fields.has_error
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let current_byte_offset this value =
      setf this Fields.current_byte_offset value

    let has_error this value = setf this Fields.has_error value
  end
end

(** OCaml Bindings for Struct [TSParseOptions] *)
module Struct_ts_parse_options = struct
  type t = Struct_ts_parse_options.t

  let t : t structure typ = Struct_ts_parse_options.t

  module Field_types = struct
    module Progress_callback = struct
      type f = Ts_parse_state.t ptr -> bool

      let f : f fn = F.ptr Ts_parse_state.t @-> returning bool

      type t = f Ctypes.static_funptr

      let t : t typ = F.static_funptr f
    end
  end

  module Fields = struct
    include Struct_ts_parse_options.Fields
    (** @inline *)
  end

  let make payload progress_callback =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.progress_callback progress_callback;
    Gc.finalise_last (fun () -> keepalive (payload, progress_callback)) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let progress_callback this = getf this Fields.progress_callback
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let progress_callback this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.progress_callback value
  end
end

(** OCaml Bindings for Enum [TSLogType] *)
module Enum_ts_log_type = struct
  include Enum_ts_log_type
end

(** OCaml Bindings for Struct [TSLogger] *)
module Struct_ts_logger = struct
  type t = Struct_ts_logger.t

  let t : t structure typ = Struct_ts_logger.t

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
    include Struct_ts_logger.Fields
    (** @inline *)
  end

  let make payload log =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.log log;
    Gc.finalise_last (fun () -> keepalive (payload, log)) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let log this = getf this Fields.log
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let log this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.log value
  end
end

(** OCaml Bindings for Struct [TSInputEdit] *)
module Struct_ts_input_edit = struct
  type t = Struct_ts_input_edit.t

  let t : t structure typ = Struct_ts_input_edit.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_input_edit.Fields
    (** @inline *)
  end

  let make start_byte old_end_byte new_end_byte start_point old_end_point
      new_end_point =
    let this = make t in
    setf this Fields.start_byte start_byte;
    setf this Fields.old_end_byte old_end_byte;
    setf this Fields.new_end_byte new_end_byte;
    setf this Fields.start_point start_point;
    setf this Fields.old_end_point old_end_point;
    setf this Fields.new_end_point new_end_point;
    this

  module Get = struct
    let start_byte this = getf this Fields.start_byte
    let old_end_byte this = getf this Fields.old_end_byte
    let new_end_byte this = getf this Fields.new_end_byte
    let start_point this = getf this Fields.start_point
    let old_end_point this = getf this Fields.old_end_point
    let new_end_point this = getf this Fields.new_end_point
  end

  module Set = struct
    let start_byte this value = setf this Fields.start_byte value
    let old_end_byte this value = setf this Fields.old_end_byte value
    let new_end_byte this value = setf this Fields.new_end_byte value
    let start_point this value = setf this Fields.start_point value
    let old_end_point this value = setf this Fields.old_end_point value
    let new_end_point this value = setf this Fields.new_end_point value
  end
end

(** OCaml Bindings for Type [ts_state_id] *)
module Ts_state_id = struct
  include Ts_state_id
  (** @inline *)
end

(** OCaml Bindings for Type [ts_symbol] *)
module Ts_symbol = struct
  include Ts_symbol
  (** @inline *)
end

(** OCaml Bindings for Type [ts_field_id] *)
module Ts_field_id = struct
  include Ts_field_id
  (** @inline *)
end

(** OCaml Bindings for Struct [TSNode] *)
module Struct_ts_node = struct
  type t = Struct_ts_node.t

  let t : t structure typ = Struct_ts_node.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_node.Fields
    (** @inline *)
  end

  let make context id tree =
    let this = make t in
    setf this Fields.context context;
    setf this Fields.id id;
    setf this Fields.tree tree;
    Gc.finalise_last (fun () -> keepalive (id, tree)) this;
    this

  module Get = struct
    let context this = getf this Fields.context
    let id this = getf this Fields.id
    let tree this = getf this Fields.tree
  end

  module Set = struct
    let context this value = setf this Fields.context value

    let id this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.id value

    let tree this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.tree value
  end
end

(** OCaml Bindings for Struct [TSTreeCursor] *)
module Struct_ts_tree_cursor = struct
  type t = Struct_ts_tree_cursor.t

  let t : t structure typ = Struct_ts_tree_cursor.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_tree_cursor.Fields
    (** @inline *)
  end

  let make tree id context =
    let this = make t in
    setf this Fields.tree tree;
    setf this Fields.id id;
    setf this Fields.context context;
    Gc.finalise_last (fun () -> keepalive (tree, id)) this;
    this

  module Get = struct
    let tree this = getf this Fields.tree
    let id this = getf this Fields.id
    let context this = getf this Fields.context
  end

  module Set = struct
    let tree this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.tree value

    let id this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.id value

    let context this value = setf this Fields.context value
  end
end

(** OCaml Bindings for Struct [TSQueryCapture] *)
module Struct_ts_query_capture = struct
  type t = Struct_ts_query_capture.t

  let t : t structure typ = Struct_ts_query_capture.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_query_capture.Fields
    (** @inline *)
  end

  let make node index =
    let this = make t in
    setf this Fields.node node;
    setf this Fields.index index;
    this

  module Get = struct
    let node this = getf this Fields.node
    let index this = getf this Fields.index
  end

  module Set = struct
    let node this value = setf this Fields.node value
    let index this value = setf this Fields.index value
  end
end

(** OCaml Bindings for Enum [TSQuantifier] *)
module Enum_ts_quantifier = struct
  include Enum_ts_quantifier
end

(** OCaml Bindings for Struct [TSQueryMatch] *)
module Struct_ts_query_match = struct
  type t = Struct_ts_query_match.t

  let t : t structure typ = Struct_ts_query_match.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_query_match.Fields
    (** @inline *)
  end

  let make id pattern_index capture_count captures =
    let this = make t in
    setf this Fields.id id;
    setf this Fields.pattern_index pattern_index;
    setf this Fields.capture_count capture_count;
    setf this Fields.captures captures;
    Gc.finalise_last (fun () -> keepalive captures) this;
    this

  module Get = struct
    let id this = getf this Fields.id
    let pattern_index this = getf this Fields.pattern_index
    let capture_count this = getf this Fields.capture_count
    let captures this = getf this Fields.captures
  end

  module Set = struct
    let id this value = setf this Fields.id value
    let pattern_index this value = setf this Fields.pattern_index value
    let capture_count this value = setf this Fields.capture_count value

    let captures this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.captures value
  end
end

(** OCaml Bindings for Enum [TSQueryPredicateStepType] *)
module Enum_ts_query_predicate_step_type = struct
  include Enum_ts_query_predicate_step_type
end

(** OCaml Bindings for Struct [TSQueryPredicateStep] *)
module Struct_ts_query_predicate_step = struct
  type t = Struct_ts_query_predicate_step.t

  let t : t structure typ = Struct_ts_query_predicate_step.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_query_predicate_step.Fields
    (** @inline *)
  end

  let make type_ value_id =
    let this = make t in
    setf this Fields.type_ type_;
    setf this Fields.value_id value_id;
    this

  module Get = struct
    let type_ this = getf this Fields.type_
    let value_id this = getf this Fields.value_id
  end

  module Set = struct
    let type_ this value = setf this Fields.type_ value
    let value_id this value = setf this Fields.value_id value
  end
end

(** OCaml Bindings for Enum [TSQueryError] *)
module Enum_ts_query_error = struct
  include Enum_ts_query_error
end

(** OCaml Bindings for Struct [TSQueryCursorState] *)
module Struct_ts_query_cursor_state = struct
  type t = Struct_ts_query_cursor_state.t

  let t : t structure typ = Struct_ts_query_cursor_state.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_query_cursor_state.Fields
    (** @inline *)
  end

  let make payload current_byte_offset =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.current_byte_offset current_byte_offset;
    Gc.finalise_last (fun () -> keepalive payload) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let current_byte_offset this = getf this Fields.current_byte_offset
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let current_byte_offset this value =
      setf this Fields.current_byte_offset value
  end
end

(** OCaml Bindings for Struct [TSQueryCursorOptions] *)
module Struct_ts_query_cursor_options = struct
  type t = Struct_ts_query_cursor_options.t

  let t : t structure typ = Struct_ts_query_cursor_options.t

  module Field_types = struct
    module Progress_callback = struct
      type f = Ts_query_cursor_state.t ptr -> bool

      let f : f fn = F.ptr Ts_query_cursor_state.t @-> returning bool

      type t = f Ctypes.static_funptr

      let t : t typ = F.static_funptr f
    end
  end

  module Fields = struct
    include Struct_ts_query_cursor_options.Fields
    (** @inline *)
  end

  let make payload progress_callback =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.progress_callback progress_callback;
    Gc.finalise_last (fun () -> keepalive (payload, progress_callback)) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let progress_callback this = getf this Fields.progress_callback
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let progress_callback this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.progress_callback value
  end
end

(** OCaml Bindings for Struct [TSLanguageMetadata] *)
module Struct_ts_language_metadata = struct
  type t = Struct_ts_language_metadata.t

  let t : t structure typ = Struct_ts_language_metadata.t

  module Field_types = struct end

  module Fields = struct
    include Struct_ts_language_metadata.Fields
    (** @inline *)
  end

  let make major_version minor_version patch_version =
    let this = make t in
    setf this Fields.major_version major_version;
    setf this Fields.minor_version minor_version;
    setf this Fields.patch_version patch_version;
    this

  module Get = struct
    let major_version this = getf this Fields.major_version
    let minor_version this = getf this Fields.minor_version
    let patch_version this = getf this Fields.patch_version
  end

  module Set = struct
    let major_version this value = setf this Fields.major_version value
    let minor_version this value = setf this Fields.minor_version value
    let patch_version this value = setf this Fields.patch_version value
  end
end

(** OCaml Bindings for Struct [wasm_engine_t] *)
module Struct_wasm_engine_t = struct
  type t = Struct_wasm_engine_t.t

  let t : t structure typ = Struct_wasm_engine_t.t

  module Field_types = struct end
end

(** OCaml Bindings for Struct [TSWasmStore] *)
module Struct_ts_wasm_store = struct
  type t = Struct_ts_wasm_store.t

  let t : t structure typ = Struct_ts_wasm_store.t

  module Field_types = struct end
end

(** OCaml Bindings for Type [ts_language] *)
module Ts_language = struct
  include Ts_language
  (** @inline *)
end

(** OCaml Bindings for Type [ts_parser] *)
module Ts_parser = struct
  include Ts_parser
  (** @inline *)
end

(** OCaml Bindings for Type [ts_tree] *)
module Ts_tree = struct
  include Ts_tree
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query] *)
module Ts_query = struct
  include Ts_query
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query_cursor] *)
module Ts_query_cursor = struct
  include Ts_query_cursor
  (** @inline *)
end

(** OCaml Bindings for Type [ts_lookahead_iterator] *)
module Ts_lookahead_iterator = struct
  include Ts_lookahead_iterator
  (** @inline *)
end

(** OCaml Bindings for Type [ts_input_encoding] *)
module Ts_input_encoding = struct
  include Ts_input_encoding
  (** @inline *)
end

(** OCaml Bindings for Type [ts_symbol_type] *)
module Ts_symbol_type = struct
  include Ts_symbol_type
  (** @inline *)
end

(** OCaml Bindings for Type [ts_point] *)
module Ts_point = struct
  include Ts_point
  (** @inline *)

  module Field_types = Struct_ts_point.Field_types
  module Fields = Struct_ts_point.Fields

  let make row column =
    let this = make t in
    setf this Fields.row row;
    setf this Fields.column column;
    this

  module Get = struct
    let row this = getf this Fields.row
    let column this = getf this Fields.column
  end

  module Set = struct
    let row this value = setf this Fields.row value
    let column this value = setf this Fields.column value
  end
end

(** OCaml Bindings for Type [ts_range] *)
module Ts_range = struct
  include Ts_range
  (** @inline *)

  module Field_types = Struct_ts_range.Field_types
  module Fields = Struct_ts_range.Fields

  let make start_point end_point start_byte end_byte =
    let this = make t in
    setf this Fields.start_point start_point;
    setf this Fields.end_point end_point;
    setf this Fields.start_byte start_byte;
    setf this Fields.end_byte end_byte;
    this

  module Get = struct
    let start_point this = getf this Fields.start_point
    let end_point this = getf this Fields.end_point
    let start_byte this = getf this Fields.start_byte
    let end_byte this = getf this Fields.end_byte
  end

  module Set = struct
    let start_point this value = setf this Fields.start_point value
    let end_point this value = setf this Fields.end_point value
    let start_byte this value = setf this Fields.start_byte value
    let end_byte this value = setf this Fields.end_byte value
  end
end

(** OCaml Bindings for Type [ts_input] *)
module Ts_input = struct
  include Ts_input
  (** @inline *)

  module Field_types = Struct_ts_input.Field_types
  module Fields = Struct_ts_input.Fields

  let make payload read encoding decode =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.read read;
    setf this Fields.encoding encoding;
    setf this Fields.decode decode;
    Gc.finalise_last (fun () -> keepalive (payload, read, decode)) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let read this = getf this Fields.read
    let encoding this = getf this Fields.encoding
    let decode this = getf this Fields.decode
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let read this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.read value

    let encoding this value = setf this Fields.encoding value

    let decode this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.decode value
  end
end

(** OCaml Bindings for Type [ts_parse_state] *)
module Ts_parse_state = struct
  include Ts_parse_state
  (** @inline *)

  module Field_types = Struct_ts_parse_state.Field_types
  module Fields = Struct_ts_parse_state.Fields

  let make payload current_byte_offset has_error =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.current_byte_offset current_byte_offset;
    setf this Fields.has_error has_error;
    Gc.finalise_last (fun () -> keepalive payload) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let current_byte_offset this = getf this Fields.current_byte_offset
    let has_error this = getf this Fields.has_error
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let current_byte_offset this value =
      setf this Fields.current_byte_offset value

    let has_error this value = setf this Fields.has_error value
  end
end

(** OCaml Bindings for Type [ts_parse_options] *)
module Ts_parse_options = struct
  include Ts_parse_options
  (** @inline *)

  module Field_types = Struct_ts_parse_options.Field_types
  module Fields = Struct_ts_parse_options.Fields

  let make payload progress_callback =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.progress_callback progress_callback;
    Gc.finalise_last (fun () -> keepalive (payload, progress_callback)) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let progress_callback this = getf this Fields.progress_callback
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let progress_callback this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.progress_callback value
  end
end

(** OCaml Bindings for Type [ts_log_type] *)
module Ts_log_type = struct
  include Ts_log_type
  (** @inline *)
end

(** OCaml Bindings for Type [ts_logger] *)
module Ts_logger = struct
  include Ts_logger
  (** @inline *)

  module Field_types = Struct_ts_logger.Field_types
  module Fields = Struct_ts_logger.Fields

  let make payload log =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.log log;
    Gc.finalise_last (fun () -> keepalive (payload, log)) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let log this = getf this Fields.log
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let log this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.log value
  end
end

(** OCaml Bindings for Type [ts_input_edit] A summary of a change to a text
    document.

    The [start_byte] and [start_point] values must be less than or equal to the
    [old_end_byte] and [old_end_point] values, respectively. Passing an edit
    that violates these invariants may produce nonsensical results. *)
module Ts_input_edit = struct
  include Ts_input_edit
  (** @inline *)

  module Field_types = Struct_ts_input_edit.Field_types
  module Fields = Struct_ts_input_edit.Fields

  let make start_byte old_end_byte new_end_byte start_point old_end_point
      new_end_point =
    let this = make t in
    setf this Fields.start_byte start_byte;
    setf this Fields.old_end_byte old_end_byte;
    setf this Fields.new_end_byte new_end_byte;
    setf this Fields.start_point start_point;
    setf this Fields.old_end_point old_end_point;
    setf this Fields.new_end_point new_end_point;
    this

  module Get = struct
    let start_byte this = getf this Fields.start_byte
    let old_end_byte this = getf this Fields.old_end_byte
    let new_end_byte this = getf this Fields.new_end_byte
    let start_point this = getf this Fields.start_point
    let old_end_point this = getf this Fields.old_end_point
    let new_end_point this = getf this Fields.new_end_point
  end

  module Set = struct
    let start_byte this value = setf this Fields.start_byte value
    let old_end_byte this value = setf this Fields.old_end_byte value
    let new_end_byte this value = setf this Fields.new_end_byte value
    let start_point this value = setf this Fields.start_point value
    let old_end_point this value = setf this Fields.old_end_point value
    let new_end_point this value = setf this Fields.new_end_point value
  end
end

(** OCaml Bindings for Type [ts_node] *)
module Ts_node = struct
  include Ts_node
  (** @inline *)

  module Field_types = Struct_ts_node.Field_types
  module Fields = Struct_ts_node.Fields

  let make context id tree =
    let this = make t in
    setf this Fields.context context;
    setf this Fields.id id;
    setf this Fields.tree tree;
    Gc.finalise_last (fun () -> keepalive (id, tree)) this;
    this

  module Get = struct
    let context this = getf this Fields.context
    let id this = getf this Fields.id
    let tree this = getf this Fields.tree
  end

  module Set = struct
    let context this value = setf this Fields.context value

    let id this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.id value

    let tree this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.tree value
  end
end

(** OCaml Bindings for Type [ts_tree_cursor] *)
module Ts_tree_cursor = struct
  include Ts_tree_cursor
  (** @inline *)

  module Field_types = Struct_ts_tree_cursor.Field_types
  module Fields = Struct_ts_tree_cursor.Fields

  let make tree id context =
    let this = make t in
    setf this Fields.tree tree;
    setf this Fields.id id;
    setf this Fields.context context;
    Gc.finalise_last (fun () -> keepalive (tree, id)) this;
    this

  module Get = struct
    let tree this = getf this Fields.tree
    let id this = getf this Fields.id
    let context this = getf this Fields.context
  end

  module Set = struct
    let tree this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.tree value

    let id this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.id value

    let context this value = setf this Fields.context value
  end
end

(** OCaml Bindings for Type [ts_query_capture] *)
module Ts_query_capture = struct
  include Ts_query_capture
  (** @inline *)

  module Field_types = Struct_ts_query_capture.Field_types
  module Fields = Struct_ts_query_capture.Fields

  let make node index =
    let this = make t in
    setf this Fields.node node;
    setf this Fields.index index;
    this

  module Get = struct
    let node this = getf this Fields.node
    let index this = getf this Fields.index
  end

  module Set = struct
    let node this value = setf this Fields.node value
    let index this value = setf this Fields.index value
  end
end

(** OCaml Bindings for Type [ts_quantifier] *)
module Ts_quantifier = struct
  include Ts_quantifier
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query_match] *)
module Ts_query_match = struct
  include Ts_query_match
  (** @inline *)

  module Field_types = Struct_ts_query_match.Field_types
  module Fields = Struct_ts_query_match.Fields

  let make id pattern_index capture_count captures =
    let this = make t in
    setf this Fields.id id;
    setf this Fields.pattern_index pattern_index;
    setf this Fields.capture_count capture_count;
    setf this Fields.captures captures;
    Gc.finalise_last (fun () -> keepalive captures) this;
    this

  module Get = struct
    let id this = getf this Fields.id
    let pattern_index this = getf this Fields.pattern_index
    let capture_count this = getf this Fields.capture_count
    let captures this = getf this Fields.captures
  end

  module Set = struct
    let id this value = setf this Fields.id value
    let pattern_index this value = setf this Fields.pattern_index value
    let capture_count this value = setf this Fields.capture_count value

    let captures this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.captures value
  end
end

(** OCaml Bindings for Type [ts_query_predicate_step_type] *)
module Ts_query_predicate_step_type = struct
  include Ts_query_predicate_step_type
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query_predicate_step] *)
module Ts_query_predicate_step = struct
  include Ts_query_predicate_step
  (** @inline *)

  module Field_types = Struct_ts_query_predicate_step.Field_types
  module Fields = Struct_ts_query_predicate_step.Fields

  let make type_ value_id =
    let this = make t in
    setf this Fields.type_ type_;
    setf this Fields.value_id value_id;
    this

  module Get = struct
    let type_ this = getf this Fields.type_
    let value_id this = getf this Fields.value_id
  end

  module Set = struct
    let type_ this value = setf this Fields.type_ value
    let value_id this value = setf this Fields.value_id value
  end
end

(** OCaml Bindings for Type [ts_query_error] *)
module Ts_query_error = struct
  include Ts_query_error
  (** @inline *)
end

(** OCaml Bindings for Type [ts_query_cursor_state] *)
module Ts_query_cursor_state = struct
  include Ts_query_cursor_state
  (** @inline *)

  module Field_types = Struct_ts_query_cursor_state.Field_types
  module Fields = Struct_ts_query_cursor_state.Fields

  let make payload current_byte_offset =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.current_byte_offset current_byte_offset;
    Gc.finalise_last (fun () -> keepalive payload) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let current_byte_offset this = getf this Fields.current_byte_offset
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let current_byte_offset this value =
      setf this Fields.current_byte_offset value
  end
end

(** OCaml Bindings for Type [ts_query_cursor_options] *)
module Ts_query_cursor_options = struct
  include Ts_query_cursor_options
  (** @inline *)

  module Field_types = Struct_ts_query_cursor_options.Field_types
  module Fields = Struct_ts_query_cursor_options.Fields

  let make payload progress_callback =
    let this = make t in
    setf this Fields.payload payload;
    setf this Fields.progress_callback progress_callback;
    Gc.finalise_last (fun () -> keepalive (payload, progress_callback)) this;
    this

  module Get = struct
    let payload this = getf this Fields.payload
    let progress_callback this = getf this Fields.progress_callback
  end

  module Set = struct
    let payload this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.payload value

    let progress_callback this value =
      Gc.finalise_last (fun () -> keepalive value) this;
      setf this Fields.progress_callback value
  end
end

(** OCaml Bindings for Type [ts_language_metadata] The metadata associated with
    a language.

    Currently, this metadata can be used to check the
    {{:https://semver.org/}Semantic Version} of the language. This version
    information should be used to signal if a given parser might be incompatible
    with existing queries when upgrading between major versions, or minor
    versions if it's in zerover. *)
module Ts_language_metadata = struct
  include Ts_language_metadata
  (** @inline *)

  module Field_types = Struct_ts_language_metadata.Field_types
  module Fields = Struct_ts_language_metadata.Fields

  let make major_version minor_version patch_version =
    let this = make t in
    setf this Fields.major_version major_version;
    setf this Fields.minor_version minor_version;
    setf this Fields.patch_version patch_version;
    this

  module Get = struct
    let major_version this = getf this Fields.major_version
    let minor_version this = getf this Fields.minor_version
    let patch_version this = getf this Fields.patch_version
  end

  module Set = struct
    let major_version this value = setf this Fields.major_version value
    let minor_version this value = setf this Fields.minor_version value
    let patch_version this value = setf this Fields.patch_version value
  end
end

(** OCaml Bindings for Type [ts_wasm_engine] *)
module Ts_wasm_engine = struct
  include Ts_wasm_engine
  (** @inline *)
end

(** OCaml Bindings for Type [ts_wasm_store] *)
module Ts_wasm_store = struct
  include Ts_wasm_store
  (** @inline *)
end

module Function_pointer_1063 = struct
  include Function_pointer_1063
  (** @inline *)

  module Ptr =
    (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
end

module Function_pointer_1053 = struct
  include Function_pointer_1053
  (** @inline *)

  module Ptr =
    (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
end

module Function_pointer_1056 = struct
  include Function_pointer_1056
  (** @inline *)

  module Ptr =
    (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
end

module Function_pointer_1060 = struct
  include Function_pointer_1060
  (** @inline *)

  module Ptr =
    (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
end

module Ts_decode_function = struct
  include Ts_decode_function
  (** @inline *)

  module Ptr =
    (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
end

(** OCaml Bindings for Type [decode_function] *)
module Decode_function = struct
  include Decode_function
  (** @inline *)
end

module Function_ts_language_abi_version = struct end
module Function_ts_language_copy = struct end
module Function_ts_language_delete = struct end
module Function_ts_language_field_count = struct end
module Function_ts_language_field_id_for_name = struct end

module Function_ts_language_field_name_for_id = struct
  module Id = Ts_field_id
end

module Function_ts_language_metadata = struct end
module Function_ts_language_name = struct end

module Function_ts_language_next_state = struct
  module State = Ts_state_id
  module Symbol = Ts_symbol
end

module Function_ts_language_state_count = struct end

module Function_ts_language_subtypes = struct
  module Supertype = Ts_symbol
end

module Function_ts_language_supertypes = struct end
module Function_ts_language_symbol_count = struct end
module Function_ts_language_symbol_for_name = struct end

module Function_ts_language_symbol_name = struct
  module Symbol = Ts_symbol
end

module Function_ts_language_symbol_type = struct
  module Symbol = Ts_symbol
end

module Function_ts_lookahead_iterator_current_symbol = struct end
module Function_ts_lookahead_iterator_current_symbol_name = struct end
module Function_ts_lookahead_iterator_delete = struct end
module Function_ts_lookahead_iterator_language = struct end

module Function_ts_lookahead_iterator_new = struct
  module State = Ts_state_id
end

module Function_ts_lookahead_iterator_next = struct end

module Function_ts_lookahead_iterator_reset = struct
  module State = Ts_state_id
end

module Function_ts_lookahead_iterator_reset_state = struct
  module State = Ts_state_id
end

module Function_ts_node_child = struct
  module Self = Ts_node
end

module Function_ts_node_child_by_field_id = struct
  module Self = Ts_node
  module Field_id = Ts_field_id
end

module Function_ts_node_child_by_field_name = struct
  module Self = Ts_node
end

module Function_ts_node_child_count = struct
  module Self = Ts_node
end

module Function_ts_node_child_with_descendant = struct
  module Self = Ts_node
  module Descendant = Ts_node
end

module Function_ts_node_descendant_count = struct
  module Self = Ts_node
end

module Function_ts_node_descendant_for_byte_range = struct
  module Self = Ts_node
end

module Function_ts_node_descendant_for_point_range = struct
  module Self = Ts_node
  module Start = Ts_point
  module End = Ts_point
end

module Function_ts_node_edit = struct end

module Function_ts_node_end_byte = struct
  module Self = Ts_node
end

module Function_ts_node_end_point = struct
  module Self = Ts_node
end

module Function_ts_node_eq = struct
  module Self = Ts_node
  module Other = Ts_node
end

module Function_ts_node_field_name_for_child = struct
  module Self = Ts_node
end

module Function_ts_node_field_name_for_named_child = struct
  module Self = Ts_node
end

module Function_ts_node_first_child_for_byte = struct
  module Self = Ts_node
end

module Function_ts_node_first_named_child_for_byte = struct
  module Self = Ts_node
end

module Function_ts_node_grammar_symbol = struct
  module Self = Ts_node
end

module Function_ts_node_grammar_type = struct
  module Self = Ts_node
end

module Function_ts_node_has_changes = struct
  module Self = Ts_node
end

module Function_ts_node_has_error = struct
  module Self = Ts_node
end

module Function_ts_node_is_error = struct
  module Self = Ts_node
end

module Function_ts_node_is_extra = struct
  module Self = Ts_node
end

module Function_ts_node_is_missing = struct
  module Self = Ts_node
end

module Function_ts_node_is_named = struct
  module Self = Ts_node
end

module Function_ts_node_is_null = struct
  module Self = Ts_node
end

module Function_ts_node_language = struct
  module Self = Ts_node
end

module Function_ts_node_named_child = struct
  module Self = Ts_node
end

module Function_ts_node_named_child_count = struct
  module Self = Ts_node
end

module Function_ts_node_named_descendant_for_byte_range = struct
  module Self = Ts_node
end

module Function_ts_node_named_descendant_for_point_range = struct
  module Self = Ts_node
  module Start = Ts_point
  module End = Ts_point
end

module Function_ts_node_next_named_sibling = struct
  module Self = Ts_node
end

module Function_ts_node_next_parse_state = struct
  module Self = Ts_node
end

module Function_ts_node_next_sibling = struct
  module Self = Ts_node
end

module Function_ts_node_parent = struct
  module Self = Ts_node
end

module Function_ts_node_parse_state = struct
  module Self = Ts_node
end

module Function_ts_node_prev_named_sibling = struct
  module Self = Ts_node
end

module Function_ts_node_prev_sibling = struct
  module Self = Ts_node
end

module Function_ts_node_start_byte = struct
  module Self = Ts_node
end

module Function_ts_node_start_point = struct
  module Self = Ts_node
end

module Function_ts_node_string = struct
  module Self = Ts_node
end

module Function_ts_node_symbol = struct
  module Self = Ts_node
end

module Function_ts_node_type = struct
  module Self = Ts_node
end

module Function_ts_parser_delete = struct end
module Function_ts_parser_included_ranges = struct end
module Function_ts_parser_language = struct end
module Function_ts_parser_logger = struct end
module Function_ts_parser_new = struct end

module Function_ts_parser_parse = struct
  module Input = Ts_input
end

module Function_ts_parser_parse_string = struct end

module Function_ts_parser_parse_string_encoding = struct
  module Encoding = Ts_input_encoding
end

module Function_ts_parser_parse_with_options = struct
  module Input = Ts_input
  module Parse_options = Ts_parse_options
end

module Function_ts_parser_print_dot_graphs = struct end
module Function_ts_parser_reset = struct end
module Function_ts_parser_set_included_ranges = struct end
module Function_ts_parser_set_language = struct end

module Function_ts_parser_set_logger = struct
  module Logger = Ts_logger
end

module Function_ts_point_edit = struct end
module Function_ts_query_capture_count = struct end
module Function_ts_query_capture_name_for_id = struct end
module Function_ts_query_capture_quantifier_for_id = struct end
module Function_ts_query_cursor_delete = struct end
module Function_ts_query_cursor_did_exceed_match_limit = struct end

module Function_ts_query_cursor_exec = struct
  module Node = Ts_node
end

module Function_ts_query_cursor_exec_with_options = struct
  module Node = Ts_node
end

module Function_ts_query_cursor_match_limit = struct end
module Function_ts_query_cursor_new = struct end
module Function_ts_query_cursor_next_capture = struct end
module Function_ts_query_cursor_next_match = struct end
module Function_ts_query_cursor_remove_match = struct end
module Function_ts_query_cursor_set_byte_range = struct end
module Function_ts_query_cursor_set_containing_byte_range = struct end

module Function_ts_query_cursor_set_containing_point_range = struct
  module Start_point = Ts_point
  module End_point = Ts_point
end

module Function_ts_query_cursor_set_match_limit = struct end
module Function_ts_query_cursor_set_max_start_depth = struct end

module Function_ts_query_cursor_set_point_range = struct
  module Start_point = Ts_point
  module End_point = Ts_point
end

module Function_ts_query_delete = struct end
module Function_ts_query_disable_capture = struct end
module Function_ts_query_disable_pattern = struct end
module Function_ts_query_end_byte_for_pattern = struct end
module Function_ts_query_is_pattern_guaranteed_at_step = struct end
module Function_ts_query_is_pattern_non_local = struct end
module Function_ts_query_is_pattern_rooted = struct end
module Function_ts_query_new = struct end
module Function_ts_query_pattern_count = struct end
module Function_ts_query_predicates_for_pattern = struct end
module Function_ts_query_start_byte_for_pattern = struct end
module Function_ts_query_string_count = struct end
module Function_ts_query_string_value_for_id = struct end
module Function_ts_range_edit = struct end

module Function_ts_set_allocator = struct
  module New_malloc = Function_pointer_1053
  module New_calloc = Function_pointer_1056
  module New_realloc = Function_pointer_1060
  module New_free = Function_pointer_1063
end

module Function_ts_tree_copy = struct end
module Function_ts_tree_cursor_copy = struct end
module Function_ts_tree_cursor_current_depth = struct end
module Function_ts_tree_cursor_current_descendant_index = struct end
module Function_ts_tree_cursor_current_field_id = struct end
module Function_ts_tree_cursor_current_field_name = struct end
module Function_ts_tree_cursor_current_node = struct end
module Function_ts_tree_cursor_delete = struct end
module Function_ts_tree_cursor_goto_descendant = struct end
module Function_ts_tree_cursor_goto_first_child = struct end
module Function_ts_tree_cursor_goto_first_child_for_byte = struct end

module Function_ts_tree_cursor_goto_first_child_for_point = struct
  module Goal_point = Ts_point
end

module Function_ts_tree_cursor_goto_last_child = struct end
module Function_ts_tree_cursor_goto_next_sibling = struct end
module Function_ts_tree_cursor_goto_parent = struct end
module Function_ts_tree_cursor_goto_previous_sibling = struct end

module Function_ts_tree_cursor_new = struct
  module Node = Ts_node
end

module Function_ts_tree_cursor_reset = struct
  module Node = Ts_node
end

module Function_ts_tree_cursor_reset_to = struct end
module Function_ts_tree_delete = struct end
module Function_ts_tree_edit = struct end
module Function_ts_tree_get_changed_ranges = struct end
module Function_ts_tree_included_ranges = struct end
module Function_ts_tree_language = struct end
module Function_ts_tree_print_dot_graph = struct end
module Function_ts_tree_root_node = struct end

module Function_ts_tree_root_node_with_offset = struct
  module Offset_extent = Ts_point
end

include Bindomando_C.Functions_unlocked_ignore_errno
(** @inline *)

include Bindomando_C.Functions_sequential_ignore_errno
(** @inline *)

include Bindomando_C.Constants

(** The latest ABI version that is supported by the current version of the
    library. When Languages are generated by the Tree-sitter CLI, they are
    assigned an ABI version number that corresponds to the current CLI version.
    The Tree-sitter library is generally backwards-compatible with languages
    generated using older CLI versions, but is not forwards-compatible. *)
let tree_sitter_language_version = !@tree_sitter_language_version

(** The earliest ABI version that is supported by the current version of the
    library. *)
let tree_sitter_min_compatible_language_version =
  !@tree_sitter_min_compatible_language_version

(** Enumeration value [TSInputEncodingUTF8] *)
let ts_input_encoding_utf8 =
  Bindomando_C.Types.Enum_ts_input_encoding.Enumerations.ts_input_encoding_utf8

(** Enumeration value [TSInputEncodingUTF16LE] *)
let ts_input_encoding_utf16_le =
  Bindomando_C.Types.Enum_ts_input_encoding.Enumerations
  .ts_input_encoding_utf16_le

(** Enumeration value [TSInputEncodingUTF16BE] *)
let ts_input_encoding_utf16_be =
  Bindomando_C.Types.Enum_ts_input_encoding.Enumerations
  .ts_input_encoding_utf16_be

(** Enumeration value [TSInputEncodingCustom] *)
let ts_input_encoding_custom =
  Bindomando_C.Types.Enum_ts_input_encoding.Enumerations
  .ts_input_encoding_custom

(** Enumeration value [TSSymbolTypeRegular] *)
let ts_symbol_type_regular =
  Bindomando_C.Types.Enum_ts_symbol_type.Enumerations.ts_symbol_type_regular

(** Enumeration value [TSSymbolTypeAnonymous] *)
let ts_symbol_type_anonymous =
  Bindomando_C.Types.Enum_ts_symbol_type.Enumerations.ts_symbol_type_anonymous

(** Enumeration value [TSSymbolTypeSupertype] *)
let ts_symbol_type_supertype =
  Bindomando_C.Types.Enum_ts_symbol_type.Enumerations.ts_symbol_type_supertype

(** Enumeration value [TSSymbolTypeAuxiliary] *)
let ts_symbol_type_auxiliary =
  Bindomando_C.Types.Enum_ts_symbol_type.Enumerations.ts_symbol_type_auxiliary

(** Enumeration value [TSLogTypeParse] *)
let ts_log_type_parse =
  Bindomando_C.Types.Enum_ts_log_type.Enumerations.ts_log_type_parse

(** Enumeration value [TSLogTypeLex] *)
let ts_log_type_lex =
  Bindomando_C.Types.Enum_ts_log_type.Enumerations.ts_log_type_lex

(** Enumeration value [TSQuantifierZero] *)
let ts_quantifier_zero =
  Bindomando_C.Types.Enum_ts_quantifier.Enumerations.ts_quantifier_zero

(** Enumeration value [TSQuantifierZeroOrOne] *)
let ts_quantifier_zero_or_one =
  Bindomando_C.Types.Enum_ts_quantifier.Enumerations.ts_quantifier_zero_or_one

(** Enumeration value [TSQuantifierZeroOrMore] *)
let ts_quantifier_zero_or_more =
  Bindomando_C.Types.Enum_ts_quantifier.Enumerations.ts_quantifier_zero_or_more

(** Enumeration value [TSQuantifierOne] *)
let ts_quantifier_one =
  Bindomando_C.Types.Enum_ts_quantifier.Enumerations.ts_quantifier_one

(** Enumeration value [TSQuantifierOneOrMore] *)
let ts_quantifier_one_or_more =
  Bindomando_C.Types.Enum_ts_quantifier.Enumerations.ts_quantifier_one_or_more

(** Enumeration value [TSQueryPredicateStepTypeDone] *)
let ts_query_predicate_step_type_done =
  Bindomando_C.Types.Enum_ts_query_predicate_step_type.Enumerations
  .ts_query_predicate_step_type_done

(** Enumeration value [TSQueryPredicateStepTypeCapture] *)
let ts_query_predicate_step_type_capture =
  Bindomando_C.Types.Enum_ts_query_predicate_step_type.Enumerations
  .ts_query_predicate_step_type_capture

(** Enumeration value [TSQueryPredicateStepTypeString] *)
let ts_query_predicate_step_type_string =
  Bindomando_C.Types.Enum_ts_query_predicate_step_type.Enumerations
  .ts_query_predicate_step_type_string

(** Enumeration value [TSQueryErrorNone] *)
let ts_query_error_none =
  Bindomando_C.Types.Enum_ts_query_error.Enumerations.ts_query_error_none

(** Enumeration value [TSQueryErrorSyntax] *)
let ts_query_error_syntax =
  Bindomando_C.Types.Enum_ts_query_error.Enumerations.ts_query_error_syntax

(** Enumeration value [TSQueryErrorNodeType] *)
let ts_query_error_node_type =
  Bindomando_C.Types.Enum_ts_query_error.Enumerations.ts_query_error_node_type

(** Enumeration value [TSQueryErrorField] *)
let ts_query_error_field =
  Bindomando_C.Types.Enum_ts_query_error.Enumerations.ts_query_error_field

(** Enumeration value [TSQueryErrorCapture] *)
let ts_query_error_capture =
  Bindomando_C.Types.Enum_ts_query_error.Enumerations.ts_query_error_capture

(** Enumeration value [TSQueryErrorStructure] *)
let ts_query_error_structure =
  Bindomando_C.Types.Enum_ts_query_error.Enumerations.ts_query_error_structure

(** Enumeration value [TSQueryErrorLanguage] *)
let ts_query_error_language =
  Bindomando_C.Types.Enum_ts_query_error.Enumerations.ts_query_error_language
