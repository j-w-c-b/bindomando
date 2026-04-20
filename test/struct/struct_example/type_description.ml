[@@@warning "-33"]

open Stubs
open Ctypes

module Types (F : Ctypes.TYPE) = struct
  open F

  (* Declarations of types *)
  module Type_declarations = struct
    (** @canonical struct_example.Types.Struct_tag_no_fields *)
    module Struct_tag_no_fields = struct
      type t

      let t : t structure typ = structure {|tag_no_fields|}
    end

    (** @canonical struct_example.Types.Struct_tag_predeclared_with_fields *)
    module Struct_tag_predeclared_with_fields = struct
      type t

      let t : t structure typ = structure {|tag_predeclared_with_fields|}
    end

    (** @canonical struct_example.Types.Struct_tagged_with_fields *)
    module Struct_tagged_with_fields = struct
      type t

      let t : t structure typ = structure {|tagged_with_fields|}
    end

    (** @canonical struct_example.Types.Struct_tagged_with_tagged_field *)
    module Struct_tagged_with_tagged_field = struct
      type t

      let t : t structure typ = structure {|tagged_with_tagged_field|}
    end

    (** @canonical struct_example.Types.Struct_tagged_with_inline_enum_field *)
    module Struct_tagged_with_inline_enum_field = struct
      type t

      let t : t structure typ = structure {|tagged_with_inline_enum_field|}
    end

    (** @canonical struct_example.Types.M___bindomando_enum_8 *)
    module M___bindomando_enum_8 = struct
      module Variants = struct
        type t =
          | Big
          | Small
      end

      module Enumerations = struct
        let big : int64 const = constant {|big|} int64_t
        let small : int64 const = constant {|small|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Big, Enumerations.big); (Variants.Small, Enumerations.small);
        ]

      let t : t typ = enum {|__bindomando_enum_8|} enumerations
    end

    (** @canonical struct_example.Types.Struct_tagged_with_inline_fn_ptr *)
    module Struct_tagged_with_inline_fn_ptr = struct
      type t

      let t : t structure typ = structure {|tagged_with_inline_fn_ptr|}
    end

    (** @canonical struct_example.Types.Struct_tagged_with_inline_struct *)
    module Struct_tagged_with_inline_struct = struct
      type t

      let t : t structure typ = structure {|tagged_with_inline_struct|}
    end

    (** @canonical struct_example.Types.M___bindomando_struct_14 *)
    module M___bindomando_struct_14 = struct
      type t

      let t : t structure typ = structure {|{
        int array[2];
    }|}
    end

    (** @canonical struct_example.Types.Struct_tagged_with_everything *)
    module Struct_tagged_with_everything = struct
      type t

      let t : t structure typ = structure {|tagged_with_everything|}
    end

    (** @canonical struct_example.Types.M___bindomando_enum_17 *)
    module M___bindomando_enum_17 = struct
      module Variants = struct
        type t =
          | Big2
          | Small2
      end

      module Enumerations = struct
        let big2 : int64 const = constant {|big2|} int64_t
        let small2 : int64 const = constant {|small2|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Big2, Enumerations.big2);
          (Variants.Small2, Enumerations.small2);
        ]

      let t : t typ = enum {|__bindomando_enum_17|} enumerations
    end

    (** @canonical struct_example.Types.M___bindomando_struct_21 *)
    module M___bindomando_struct_21 = struct
      type t

      let t : t structure typ = structure {|{
        int array[2];
    }|}
    end

    (** @canonical struct_example.Types.Struct_tagged_with_typedef_tag *)
    module Struct_tagged_with_typedef_tag = struct
      type t

      let t : t structure typ = structure {|tagged_with_typedef_tag|}
    end

    (** @canonical struct_example.Types.Struct_tagged_with_typedef_predeclared
    *)
    module Struct_tagged_with_typedef_predeclared = struct
      type t

      let t : t structure typ = structure {|tagged_with_typedef_predeclared|}
    end

    (** @canonical struct_example.Types.Struct_tag_declared_then_typedef_then_fields
    *)
    module Struct_tag_declared_then_typedef_then_fields = struct
      type t

      let t : t structure typ =
        structure {|tag_declared_then_typedef_then_fields|}
    end

    (** @canonical struct_example.Types.Struct_tag_declared_then_tyedpef_then_fields
    *)
    module Struct_tag_declared_then_tyedpef_then_fields = struct
      type t

      let t : t structure typ =
        structure {|tag_declared_then_tyedpef_then_fields|}
    end

    (** @canonical struct_example.Types.Anonymous_struct_typedef *)
    module Anonymous_struct_typedef = struct
      type _t
      type t = _t structure

      let _t : _t structure typ = structure ""
      let t : t typ = typedef _t {|anonymous_struct_typedef|}
    end

    (** @canonical struct_example.Types.Tagged_with_typedef_typedef *)
    module Tagged_with_typedef_typedef = struct
      type t = Struct_tagged_with_typedef_tag.t structure

      let t : t typ = Struct_tagged_with_typedef_tag.t
    end

    (** @canonical struct_example.Types.Then_typedefed *)
    module Then_typedefed = struct
      type t = Struct_tagged_with_typedef_predeclared.t structure

      let t : t typ = Struct_tagged_with_typedef_predeclared.t
    end

    (** @canonical struct_example.Types.Tag_declared_then_tyedpef_then_fields_typedef
    *)
    module Tag_declared_then_tyedpef_then_fields_typedef = struct
      type t = Struct_tag_declared_then_tyedpef_then_fields.t structure

      let t : t typ = Struct_tag_declared_then_tyedpef_then_fields.t
    end
  end

  open Type_declarations

  (* Definitions of types *)

  module Struct_tag_no_fields = struct
    (* model Struct 1 *)
    type t = Struct_tag_no_fields.t

    let t : t structure typ = Struct_tag_no_fields.t

    module Field_types = struct end
  end

  module Struct_tag_predeclared_with_fields = struct
    (* model Struct 2 *)
    type t = Struct_tag_predeclared_with_fields.t

    let t : t structure typ = Struct_tag_predeclared_with_fields.t

    module Field_types = struct end

    module Fields = struct
      let field = F.field t "field" int
    end

    let () = seal t
  end

  module Struct_tagged_with_fields = struct
    (* model Struct 4 *)
    type t = Struct_tagged_with_fields.t

    let t : t structure typ = Struct_tagged_with_fields.t

    module Field_types = struct end

    module Fields = struct
      let field = F.field t "field" int
    end

    let () = seal t
  end

  module Struct_tagged_with_tagged_field = struct
    (* model Struct 5 *)
    type t = Struct_tagged_with_tagged_field.t

    let t : t structure typ = Struct_tagged_with_tagged_field.t

    module Field_types = struct end

    module Fields = struct
      let ptr = F.field t "ptr" (F.ptr t)
    end

    let () = seal t
  end

  module Struct_tagged_with_inline_enum_field = struct
    (* model Struct 7 *)
    type t = Struct_tagged_with_inline_enum_field.t

    let t : t structure typ = Struct_tagged_with_inline_enum_field.t

    module Field_types = struct
      module Size = struct
        include M___bindomando_enum_8
        (** @inline *)
      end
    end

    module Fields = struct
      let size = F.field t "size" Field_types.Size.t
    end

    let () = seal t
  end

  (* Enum *)
  module M___bindomando_enum_8 = struct
    include M___bindomando_enum_8
    (** @inline *)
  end

  module Struct_tagged_with_inline_fn_ptr = struct
    (* model Struct 9 *)
    type t = Struct_tagged_with_inline_fn_ptr.t

    let t : t structure typ = Struct_tagged_with_inline_fn_ptr.t

    module Field_types = struct
      module Fun = struct
        type f = Struct_tagged_with_inline_fn_ptr.t structure ptr -> int

        let f : f fn =
          F.ptr Struct_tagged_with_inline_fn_ptr.t @-> returning int

        type t = f Ctypes.static_funptr

        let t : t typ = F.static_funptr f
      end
    end

    module Fields = struct
      let fun_ = F.field t "fun" Field_types.Fun.t
    end

    let () = seal t
  end

  module Struct_tagged_with_inline_struct = struct
    (* model Struct 13 *)
    type t = Struct_tagged_with_inline_struct.t

    let t : t structure typ = Struct_tagged_with_inline_struct.t

    module Field_types = struct end

    module Fields = struct
      let nested_with_array =
        F.field t "nested_with_array" M___bindomando_struct_14.t
    end

    let () = seal t
  end

  module M___bindomando_struct_14 = struct
    (* model Struct 14 *)
    type t = M___bindomando_struct_14.t

    let t : t structure typ = M___bindomando_struct_14.t

    module Field_types = struct end

    module Fields = struct
      let array = F.field t "array" (array 2 int)
    end

    let () = seal t
  end

  module Struct_tagged_with_everything = struct
    (* model Struct 16 *)
    type t = Struct_tagged_with_everything.t

    let t : t structure typ = Struct_tagged_with_everything.t

    module Field_types = struct
      module Size = struct
        include M___bindomando_enum_17
        (** @inline *)
      end

      module Fun = struct
        type f = Struct_tagged_with_inline_fn_ptr.t structure ptr -> int

        let f : f fn =
          F.ptr Struct_tagged_with_inline_fn_ptr.t @-> returning int

        type t = f Ctypes.static_funptr

        let t : t typ = F.static_funptr f
      end
    end

    module Fields = struct
      let field = F.field t "field" int
      let size = F.field t "size" Field_types.Size.t
      let fun_ = F.field t "fun" Field_types.Fun.t

      let nested_with_array =
        F.field t "nested_with_array" M___bindomando_struct_21.t

      let nested_by_tag =
        F.field t "nested_by_tag" Struct_tagged_with_inline_struct.t
    end

    let () = seal t
  end

  (* Enum *)
  module M___bindomando_enum_17 = struct
    include M___bindomando_enum_17
    (** @inline *)
  end

  module M___bindomando_struct_21 = struct
    (* model Struct 21 *)
    type t = M___bindomando_struct_21.t

    let t : t structure typ = M___bindomando_struct_21.t

    module Field_types = struct end

    module Fields = struct
      let array = F.field t "array" (array 2 int)
    end

    let () = seal t
  end

  module Struct_tagged_with_typedef_tag = struct
    (* model Struct 24 *)
    type t = Struct_tagged_with_typedef_tag.t

    let t : t structure typ = Struct_tagged_with_typedef_tag.t

    module Tagged_with_typedef_typedef = struct
      type t = Tagged_with_typedef_typedef.t

      let t = Tagged_with_typedef_typedef.t
    end

    module Field_types = struct end

    module Fields = struct
      let field = F.field t "field" int
    end

    let () = seal t
  end

  module Tagged_with_typedef_typedef =
    Struct_tagged_with_typedef_tag.Tagged_with_typedef_typedef

  module Struct_tagged_with_typedef_predeclared = struct
    (* model Struct 26 *)
    type t = Struct_tagged_with_typedef_predeclared.t

    let t : t structure typ = Struct_tagged_with_typedef_predeclared.t

    module Then_typedefed = struct
      type t = Then_typedefed.t

      let t = Then_typedefed.t
    end

    module Field_types = struct end

    module Fields = struct
      let field = F.field t "field" int
    end

    let () = seal t
  end

  module Then_typedefed = Struct_tagged_with_typedef_predeclared.Then_typedefed

  module Struct_tag_declared_then_typedef_then_fields = struct
    (* model Struct 28 *)
    type t = Struct_tag_declared_then_typedef_then_fields.t

    let t : t structure typ = Struct_tag_declared_then_typedef_then_fields.t

    module Field_types = struct end

    module Fields = struct
      let field = F.field t "field" int
    end

    let () = seal t
  end

  module Struct_tag_declared_then_tyedpef_then_fields = struct
    (* model Struct 29 *)
    type t = Struct_tag_declared_then_tyedpef_then_fields.t

    let t : t structure typ = Struct_tag_declared_then_tyedpef_then_fields.t

    module Tag_declared_then_tyedpef_then_fields_typedef = struct
      type t = Tag_declared_then_tyedpef_then_fields_typedef.t

      let t = Tag_declared_then_tyedpef_then_fields_typedef.t
    end

    module Field_types = struct end
  end

  module Tag_declared_then_tyedpef_then_fields_typedef =
    Struct_tag_declared_then_tyedpef_then_fields
    .Tag_declared_then_tyedpef_then_fields_typedef

  module Anonymous_struct_typedef = struct
    (* model Struct 23 *)
    type _t = Anonymous_struct_typedef._t

    let _t : _t structure typ = Anonymous_struct_typedef._t

    type t = Anonymous_struct_typedef.t

    let t : t typ = Anonymous_struct_typedef.t

    module Field_types = struct end

    module Fields = struct
      let field = F.field t "field" int
    end

    let () = seal t
  end
  (* declarations *)
end
