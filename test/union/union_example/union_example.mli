[@@@warning "-33"]

(** {1 union_example} *)

(**/**)

module Bindomando_C = Bindomando_C

(**/**)

open Ctypes
open Bindomando_C.Types

(** {2 Types} *)

(** OCaml Bindings for Union [tag_no_fields] *)
module Union_tag_no_fields : sig
  type t = Union_tag_no_fields.t

  val t : t union typ

  module Field_types : sig end
end

(** OCaml Bindings for Union [tag_predeclared_with_fields] *)
module Union_tag_predeclared_with_fields : sig
  type t = Union_tag_predeclared_with_fields.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of Union_tag_predeclared_with_fields.Fields
    (** @inline *)
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    t union

  module Get : sig
    val field : t union -> int
  end

  module Set : sig
    val field : t union -> int -> unit
  end
end

(** OCaml Bindings for Union [tagged_with_fields] *)
module Union_tagged_with_fields : sig
  type t = Union_tagged_with_fields.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of Union_tagged_with_fields.Fields
    (** @inline *)
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    t union

  module Get : sig
    val field : t union -> int
  end

  module Set : sig
    val field : t union -> int -> unit
  end
end

(** OCaml Bindings for Union [tagged_with_tagged_field] *)
module Union_tagged_with_tagged_field : sig
  type t = Union_tagged_with_tagged_field.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of Union_tagged_with_tagged_field.Fields
    (** @inline *)
  end

  val make :
    (* parameter ptr has type null *) Union_tagged_with_tagged_field.t union ptr ->
    t union

  module Get : sig
    val ptr : t union -> Union_tagged_with_tagged_field.t union ptr
  end

  module Set : sig
    val ptr : t union -> Union_tagged_with_tagged_field.t union ptr -> unit
  end
end

(** OCaml Bindings for Union [tagged_with_inline_enum_field] *)
module Union_tagged_with_inline_enum_field : sig
  type t = Union_tagged_with_inline_enum_field.t

  val t : t union typ

  module Field_types : sig
    module Size : sig
      include module type of M___bindomando_enum_8
      (** @inline *)
    end
  end

  module Fields : sig
    include module type of Union_tagged_with_inline_enum_field.Fields
    (** @inline *)
  end

  val make :
    (* parameter size has type {
  "MODEL_TYPE": "Enum",
  "id": 8,
  "c_name": "__bindomando_enum_8",
  "name": "__bindomando_enum_8",
  "skip": false,
  "typedef": null,
  "tag": null,
  "type": "M___bindomando_enum_8.t",
  "module": "M___bindomando_enum_8",
  "type_value": "M___bindomando_enum_8.t",
  "underlying_type": "int",
  "underlying_type_value": "int",
  "enumeration":
    [
      {
        "c_name": "big",
        "variant_name": "Big",
        "name": "big",
        "docs": null
      },
      {
        "c_name": "small",
        "variant_name": "Small",
        "name": "small",
        "docs": null
      }
    ],
  "flag_enum": false,
  "deprecated": null,
  "dependencies": [
                    3,
                    8
                  ],
  "docs": null,
  "text": "{ big, small }",
  "is_typedef": false,
  "agg_id": 7
} *)
    Field_types.Size.t ->
    t union

  module Get : sig
    val size : t union -> Field_types.Size.t
  end

  module Set : sig
    val size : t union -> Field_types.Size.t -> unit
  end
end

(** OCaml Bindings for Type [__bindomando_enum_8] *)
module M___bindomando_enum_8 : sig
  include module type of M___bindomando_enum_8.Variants
  (** @inline *)

  val t : t typ
  (** Value representing the type *)
end

(** OCaml Bindings for Union [tagged_with_inline_fn_ptr] *)
module Union_tagged_with_inline_fn_ptr : sig
  type t = Union_tagged_with_inline_fn_ptr.t

  val t : t union typ

  module Field_types : sig
    module Fun : sig
      type f = Union_tagged_with_inline_fn_ptr.t union ptr -> int

      val f : f fn

      type t = f Ctypes.static_funptr

      val t : t typ
    end
  end

  module Fields : sig
    include module type of Union_tagged_with_inline_fn_ptr.Fields
    (** @inline *)
  end

  val make :
    (* parameter fun_ has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 12,
  "type_id": 11,
  "module": "Function_pointer_12",
  "type": "Function_pointer_12.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_12.t",
  "fn_type": "Union_tagged_with_inline_fn_ptr.t union ptr -> int",
  "fn_type_value":
    "F.ptr (Union_tagged_with_inline_fn_ptr.t) @-> returning (int)",
  "skip": false,
  "dependencies": [
                    3,
                    9,
                    10,
                    11,
                    12
                  ],
  "parameters": {
                  "arg": 10
                },
  "agg_id": 9
} *)
    Field_types.Fun.t ->
    t union

  module Get : sig
    val fun_ : t union -> Field_types.Fun.t
  end

  module Set : sig
    val fun_ : t union -> Field_types.Fun.t -> unit
  end
end

(** OCaml Bindings for Union [tagged_with_inline_union] *)
module Union_tagged_with_inline_union : sig
  type t = Union_tagged_with_inline_union.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of Union_tagged_with_inline_union.Fields
    (** @inline *)
  end

  val make :
    (* parameter nested_with_array has type {
  "MODEL_TYPE": "Union",
  "id": 14,
  "tag": null,
  "skip": false,
  "name": "__bindomando_union_14",
  "typedef": null,
  "type": "M___bindomando_union_14.t union",
  "type_value": "M___bindomando_union_14.t",
  "module": "M___bindomando_union_14",
  "text": "{\n        int array[2];\n    }",
  "fields":
    [
      {
        "c_name": "array",
        "name": "array",
        "type": "int carray",
        "type_id": 15,
        "bits": null,
        "type_value": "array 2 (int)",
        "is_pointer": false,
        "module": null,
        "docs": null
      }
    ],
  "dependencies": [
                    3,
                    14,
                    15
                  ],
  "docs": null,
  "is_typedef": false
} *)
    M___bindomando_union_14.t union ->
    t union

  module Get : sig
    val nested_with_array : t union -> M___bindomando_union_14.t union
  end

  module Set : sig
    val nested_with_array : t union -> M___bindomando_union_14.t union -> unit
  end
end

(** OCaml Bindings for Type [__bindomando_union_14] *)
module M___bindomando_union_14 : sig
  type t = M___bindomando_union_14.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of M___bindomando_union_14.Fields
    (** @inline *)
  end

  val make :
    (* parameter array has type {
  "MODEL_TYPE": "Array",
  "type": "int carray",
  "module": "Array_15",
  "size": 2,
  "type_id": 3,
  "type_value": "array 2 (int)",
  "dependencies": [
                    3,
                    15
                  ]
} *)
    int carray ->
    t union

  module Get : sig
    val array : t union -> int carray
  end

  module Set : sig
    val array : t union -> int carray -> unit
  end
end

(** OCaml Bindings for Union [tagged_with_everything] *)
module Union_tagged_with_everything : sig
  type t = Union_tagged_with_everything.t

  val t : t union typ

  module Field_types : sig
    module Size : sig
      include module type of M___bindomando_enum_17
      (** @inline *)
    end

    module Fun : sig
      type f = Union_tagged_with_inline_fn_ptr.t union ptr -> int

      val f : f fn

      type t = f Ctypes.static_funptr

      val t : t typ
    end
  end

  module Fields : sig
    include module type of Union_tagged_with_everything.Fields
    (** @inline *)
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    (* parameter size has type {
  "MODEL_TYPE": "Enum",
  "id": 17,
  "c_name": "__bindomando_enum_17",
  "name": "__bindomando_enum_17",
  "skip": false,
  "typedef": null,
  "tag": null,
  "type": "M___bindomando_enum_17.t",
  "module": "M___bindomando_enum_17",
  "type_value": "M___bindomando_enum_17.t",
  "underlying_type": "int",
  "underlying_type_value": "int",
  "enumeration":
    [
      {
        "c_name": "big2",
        "variant_name": "Big2",
        "name": "big2",
        "docs": null
      },
      {
        "c_name": "small2",
        "variant_name": "Small2",
        "name": "small2",
        "docs": null
      }
    ],
  "flag_enum": false,
  "deprecated": null,
  "dependencies": [
                    3,
                    17
                  ],
  "docs": null,
  "text": "{ big2, small2 }",
  "is_typedef": false,
  "agg_id": 16
} *)
    Field_types.Size.t ->
    (* parameter fun_ has type {
  "MODEL_TYPE": "Function_pointer",
  "id": 20,
  "type_id": 19,
  "module": "Function_pointer_20",
  "type": "Function_pointer_20.t Ctypes.static_funptr",
  "type_value": "F.static_funptr Function_pointer_20.t",
  "fn_type": "Union_tagged_with_inline_fn_ptr.t union ptr -> int",
  "fn_type_value":
    "F.ptr (Union_tagged_with_inline_fn_ptr.t) @-> returning (int)",
  "skip": false,
  "dependencies": [
                    3,
                    9,
                    18,
                    19,
                    20
                  ],
  "parameters": {
                  "arg": 18
                },
  "agg_id": 16
} *)
    Field_types.Fun.t ->
    (* parameter nested_with_array has type {
  "MODEL_TYPE": "Union",
  "id": 21,
  "tag": null,
  "skip": false,
  "name": "__bindomando_union_21",
  "typedef": null,
  "type": "M___bindomando_union_21.t union",
  "type_value": "M___bindomando_union_21.t",
  "module": "M___bindomando_union_21",
  "text": "{\n        int array[2];\n    }",
  "fields":
    [
      {
        "c_name": "array",
        "name": "array",
        "type": "int carray",
        "type_id": 15,
        "bits": null,
        "type_value": "array 2 (int)",
        "is_pointer": false,
        "module": null,
        "docs": null
      }
    ],
  "dependencies": [
                    3,
                    15,
                    21
                  ],
  "docs": null,
  "is_typedef": false
} *)
    M___bindomando_union_21.t union ->
    (* parameter nested_by_tag has type {
  "MODEL_TYPE": "Union",
  "id": 13,
  "tag": "tagged_with_inline_union",
  "skip": false,
  "name": "union_tagged_with_inline_union",
  "typedef": null,
  "type": "Union_tagged_with_inline_union.t union",
  "type_value": "Union_tagged_with_inline_union.t",
  "module": "Union_tagged_with_inline_union",
  "text":
    "{\n    union {\n        int array[2];\n    } nested_with_array;\n}",
  "fields":
    [
      {
        "c_name": "nested_with_array",
        "name": "nested_with_array",
        "type": "M___bindomando_union_14.t union",
        "type_id": 14,
        "bits": null,
        "type_value": "M___bindomando_union_14.t",
        "is_pointer": false,
        "module": null,
        "docs": null
      }
    ],
  "dependencies": [
                    13
                  ],
  "docs": null,
  "is_typedef": false
} *)
    Union_tagged_with_inline_union.t union ->
    t union

  module Get : sig
    val field : t union -> int
    val size : t union -> Field_types.Size.t
    val fun_ : t union -> Field_types.Fun.t
    val nested_with_array : t union -> M___bindomando_union_21.t union
    val nested_by_tag : t union -> Union_tagged_with_inline_union.t union
  end

  module Set : sig
    val field : t union -> int -> unit
    val size : t union -> Field_types.Size.t -> unit
    val fun_ : t union -> Field_types.Fun.t -> unit
    val nested_with_array : t union -> M___bindomando_union_21.t union -> unit

    val nested_by_tag :
      t union -> Union_tagged_with_inline_union.t union -> unit
  end
end

(** OCaml Bindings for Type [__bindomando_enum_17] *)
module M___bindomando_enum_17 : sig
  include module type of M___bindomando_enum_17.Variants
  (** @inline *)

  val t : t typ
  (** Value representing the type *)
end

(** OCaml Bindings for Type [__bindomando_union_21] *)
module M___bindomando_union_21 : sig
  type t = M___bindomando_union_21.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of M___bindomando_union_21.Fields
    (** @inline *)
  end

  val make :
    (* parameter array has type {
  "MODEL_TYPE": "Array",
  "type": "int carray",
  "module": "Array_15",
  "size": 2,
  "type_id": 3,
  "type_value": "array 2 (int)",
  "dependencies": [
                    3,
                    15
                  ]
} *)
    int carray ->
    t union

  module Get : sig
    val array : t union -> int carray
  end

  module Set : sig
    val array : t union -> int carray -> unit
  end
end

(** OCaml Bindings for Union [tagged_with_typedef_tag] *)
module Union_tagged_with_typedef_tag : sig
  type t = Union_tagged_with_typedef_tag.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of Union_tagged_with_typedef_tag.Fields
    (** @inline *)
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    t union

  module Get : sig
    val field : t union -> int
  end

  module Set : sig
    val field : t union -> int -> unit
  end
end

(** OCaml Bindings for Union [tagged_with_typedef_predeclared] *)
module Union_tagged_with_typedef_predeclared : sig
  type t = Union_tagged_with_typedef_predeclared.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of Union_tagged_with_typedef_predeclared.Fields
    (** @inline *)
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    t union

  module Get : sig
    val field : t union -> int
  end

  module Set : sig
    val field : t union -> int -> unit
  end
end

(** OCaml Bindings for Union [tag_declared_then_typedef_then_fields] *)
module Union_tag_declared_then_typedef_then_fields : sig
  type t = Union_tag_declared_then_typedef_then_fields.t

  val t : t union typ

  module Field_types : sig end

  module Fields : sig
    include module type of Union_tag_declared_then_typedef_then_fields.Fields
    (** @inline *)
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    t union

  module Get : sig
    val field : t union -> int
  end

  module Set : sig
    val field : t union -> int -> unit
  end
end

(** OCaml Bindings for Union [tag_declared_then_tyedpef_then_fields] *)
module Union_tag_declared_then_tyedpef_then_fields : sig
  type t = Union_tag_declared_then_tyedpef_then_fields.t

  val t : t union typ

  module Field_types : sig end
end

(** OCaml Bindings for Type [anonymous_union_typedef] *)
module Anonymous_union_typedef : sig
  type t = Anonymous_union_typedef.t

  val t : t typ

  module Field_types : sig end

  module Fields : sig
    include module type of Anonymous_union_typedef.Fields
    (** @inline *)
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    t

  module Get : sig
    val field : t -> int
  end

  module Set : sig
    val field : t -> int -> unit
  end
end

(** OCaml Bindings for Type [tagged_with_typedef_typedef] *)
module Tagged_with_typedef_typedef : sig
  include module type of Tagged_with_typedef_typedef
  (** @inline *)

  module Field_types : sig
    include module type of Union_tagged_with_typedef_tag.Field_types
  end

  module Fields : sig
    include module type of Union_tagged_with_typedef_tag.Fields
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    t

  module Get : sig
    val field : t -> int
  end

  module Set : sig
    val field : t -> int -> unit
  end
end

(** OCaml Bindings for Type [then_typedefed] *)
module Then_typedefed : sig
  include module type of Then_typedefed
  (** @inline *)

  module Field_types : sig
    include module type of Union_tagged_with_typedef_predeclared.Field_types
  end

  module Fields : sig
    include module type of Union_tagged_with_typedef_predeclared.Fields
  end

  val make :
    (* parameter field has type {
  "MODEL_TYPE": "Type_identifier",
  "id": 3,
  "c_name": "int",
  "name": "int",
  "type": "int",
  "type_value": "int",
  "skip": true,
  "dependencies": [
                    
                  ]
} *)
    int ->
    t

  module Get : sig
    val field : t -> int
  end

  module Set : sig
    val field : t -> int -> unit
  end
end

(** OCaml Bindings for Type [tag_declared_then_tyedpef_then_fields_typedef] *)
module Tag_declared_then_tyedpef_then_fields_typedef : sig
  include module type of Tag_declared_then_tyedpef_then_fields_typedef
  (** @inline *)
end

(* Function parameter types *)

(** {2 Functions} *)

(** {2 Constants} *)

include module type of Bindomando_C.Constants
(** @inline *)

val big : int64
(** Enumeration value [big] *)

val small : int64
(** Enumeration value [small] *)

val big2 : int64
(** Enumeration value [big2] *)

val small2 : int64
(** Enumeration value [small2] *)
