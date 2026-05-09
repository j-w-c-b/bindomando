[@@@warning "-33"]

open Stubs





open Ctypes

module Types (F : Ctypes.TYPE) = struct
  open F
  (* Declarations of types *)
  module Type_declarations = struct

    

    (** @canonical union_example.Types.Union_tag_no_fields *)
    module Union_tag_no_fields = struct
      type t
      let t : t union typ = union {|tag_no_fields|}
    end

    

    (** @canonical union_example.Types.Union_tag_predeclared_with_fields *)
    module Union_tag_predeclared_with_fields = struct
      type t
      let t : t union typ = union {|tag_predeclared_with_fields|}
    end

    

    (** @canonical union_example.Types.Union_tagged_with_fields *)
    module Union_tagged_with_fields = struct
      type t
      let t : t union typ = union {|tagged_with_fields|}
    end

    

    (** @canonical union_example.Types.Union_tagged_with_tagged_field *)
    module Union_tagged_with_tagged_field = struct
      type t
      let t : t union typ = union {|tagged_with_tagged_field|}
    end

    

    (** @canonical union_example.Types.Union_tagged_with_inline_enum_field *)
    module Union_tagged_with_inline_enum_field = struct
      type t
      let t : t union typ = union {|tagged_with_inline_enum_field|}
    end

    

    (** @canonical union_example.Types.M___bindomando_enum_8 *)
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

      include Variants (** @inline *)

      let enumerations : (t * int64 const) list = [
        (Variants.Big, Enumerations.big);
        (Variants.Small, Enumerations.small);
      ]
        let t : t typ = enum {|__bindomando_enum_8|} enumerations
    end

    

    (** @canonical union_example.Types.Union_tagged_with_inline_fn_ptr *)
    module Union_tagged_with_inline_fn_ptr = struct
      type t
      let t : t union typ = union {|tagged_with_inline_fn_ptr|}
    end

    

    (** @canonical union_example.Types.Union_tagged_with_inline_union *)
    module Union_tagged_with_inline_union = struct
      type t
      let t : t union typ = union {|tagged_with_inline_union|}
    end

    

    (** @canonical union_example.Types.M___bindomando_union_14 *)
    module M___bindomando_union_14 = struct
      type t
      let t : t union typ = union {|{
        int array[2];
    }|}
    end

    

    (** @canonical union_example.Types.Union_tagged_with_everything *)
    module Union_tagged_with_everything = struct
      type t
      let t : t union typ = union {|tagged_with_everything|}
    end

    

    (** @canonical union_example.Types.M___bindomando_enum_17 *)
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

      include Variants (** @inline *)

      let enumerations : (t * int64 const) list = [
        (Variants.Big2, Enumerations.big2);
        (Variants.Small2, Enumerations.small2);
      ]
        let t : t typ = enum {|__bindomando_enum_17|} enumerations
    end

    

    (** @canonical union_example.Types.M___bindomando_union_21 *)
    module M___bindomando_union_21 = struct
      type t
      let t : t union typ = union {|{
        int array[2];
    }|}
    end

    

    (** @canonical union_example.Types.Union_tagged_with_typedef_tag *)
    module Union_tagged_with_typedef_tag = struct
      type t
      let t : t union typ = union {|tagged_with_typedef_tag|}
    end

    

    (** @canonical union_example.Types.Union_tagged_with_typedef_predeclared *)
    module Union_tagged_with_typedef_predeclared = struct
      type t
      let t : t union typ = union {|tagged_with_typedef_predeclared|}
    end

    

    (** @canonical union_example.Types.Union_tag_declared_then_typedef_then_fields *)
    module Union_tag_declared_then_typedef_then_fields = struct
      type t
      let t : t union typ = union {|tag_declared_then_typedef_then_fields|}
    end

    

    (** @canonical union_example.Types.Union_tag_declared_then_tyedpef_then_fields *)
    module Union_tag_declared_then_tyedpef_then_fields = struct
      type t
      let t : t union typ = union {|tag_declared_then_tyedpef_then_fields|}
    end

    

    (** @canonical union_example.Types.Anonymous_union_typedef *)
    module Anonymous_union_typedef = struct
      type _t
      type t = _t union
      let _t : _t union typ = union ""
      let t : t typ = typedef _t {|anonymous_union_typedef|}
    end

    

    (** @canonical union_example.Types.Tagged_with_typedef_typedef *)
    module Tagged_with_typedef_typedef = struct
      type t = Union_tagged_with_typedef_tag.t union
      let t : t typ = Union_tagged_with_typedef_tag.t
    end

    

    (** @canonical union_example.Types.Then_typedefed *)
    module Then_typedefed = struct
      type t = Union_tagged_with_typedef_predeclared.t union
      let t : t typ = Union_tagged_with_typedef_predeclared.t
    end

    

    (** @canonical union_example.Types.Tag_declared_then_tyedpef_then_fields_typedef *)
    module Tag_declared_then_tyedpef_then_fields_typedef = struct
      type t = Union_tag_declared_then_tyedpef_then_fields.t union
      let t : t typ = Union_tag_declared_then_tyedpef_then_fields.t
    end
  end

  open Type_declarations

  (* Definitions of types *)

  module Union_tag_no_fields = struct
    (* model Union 1 *)
    type t = Union_tag_no_fields.t
    let t : t union typ = Union_tag_no_fields.t
    module Field_types = struct
    end
  end

  module Union_tag_predeclared_with_fields = struct
    (* model Union 2 *)
    type t = Union_tag_predeclared_with_fields.t
    let t : t union typ = Union_tag_predeclared_with_fields.t
    module Field_types = struct
    end
    module Fields = struct
      let field = F.field t "field" (int)
    end
    let () = seal t
  end

  module Union_tagged_with_fields = struct
    (* model Union 4 *)
    type t = Union_tagged_with_fields.t
    let t : t union typ = Union_tagged_with_fields.t
    module Field_types = struct
    end
    module Fields = struct
      let field = F.field t "field" (int)
    end
    let () = seal t
  end

  module Union_tagged_with_tagged_field = struct
    (* model Union 5 *)
    type t = Union_tagged_with_tagged_field.t
    let t : t union typ = Union_tagged_with_tagged_field.t
    module Field_types = struct
    end
    module Fields = struct
      let ptr = F.field t "ptr" (F.ptr (t))
    end
    let () = seal t
  end

  module Union_tagged_with_inline_enum_field = struct
    (* model Union 7 *)
    type t = Union_tagged_with_inline_enum_field.t
    let t : t union typ = Union_tagged_with_inline_enum_field.t
    module Field_types = struct
      module Size = struct
        include M___bindomando_enum_8 (** @inline *)
      end
    end
    module Fields = struct
      let size = F.field t "size" (Field_types.Size.t)
    end
    let () = seal t
  end

    (* Enum *)
    module M___bindomando_enum_8 = struct
      include M___bindomando_enum_8
      (** @inline *)
    end

  module Union_tagged_with_inline_fn_ptr = struct
    (* model Union 9 *)
    type t = Union_tagged_with_inline_fn_ptr.t
    let t : t union typ = Union_tagged_with_inline_fn_ptr.t
    module Field_types = struct
      module Fun = struct
        type f = Union_tagged_with_inline_fn_ptr.t union ptr -> int
        let f : f fn = F.ptr (Union_tagged_with_inline_fn_ptr.t) @-> returning (int)

        type t = f Ctypes.static_funptr
        let t : t typ = F.static_funptr f
      end
    end
    module Fields = struct
      let fun_ = F.field t "fun" (Field_types.Fun.t)
    end
    let () = seal t
  end

  module Union_tagged_with_inline_union = struct
    (* model Union 13 *)
    type t = Union_tagged_with_inline_union.t
    let t : t union typ = Union_tagged_with_inline_union.t
    module Field_types = struct
    end
    module Fields = struct
      let nested_with_array = F.field t "nested_with_array" (M___bindomando_union_14.t)
    end
    let () = seal t
  end

  module M___bindomando_union_14 = struct
    (* model Union 14 *)
    type t = M___bindomando_union_14.t
    let t : t union typ = M___bindomando_union_14.t
    module Field_types = struct
    end
    module Fields = struct
      let array = F.field t "array" (array 2 (int))
    end
    let () = seal t
  end

  module Union_tagged_with_everything = struct
    (* model Union 16 *)
    type t = Union_tagged_with_everything.t
    let t : t union typ = Union_tagged_with_everything.t
    module Field_types = struct
      module Size = struct
        include M___bindomando_enum_17 (** @inline *)
      end
      module Fun = struct
        type f = Union_tagged_with_inline_fn_ptr.t union ptr -> int
        let f : f fn = F.ptr (Union_tagged_with_inline_fn_ptr.t) @-> returning (int)

        type t = f Ctypes.static_funptr
        let t : t typ = F.static_funptr f
      end
    end
    module Fields = struct
      let field = F.field t "field" (int)
      let size = F.field t "size" (Field_types.Size.t)
      let fun_ = F.field t "fun" (Field_types.Fun.t)
      let nested_with_array = F.field t "nested_with_array" (M___bindomando_union_21.t)
      let nested_by_tag = F.field t "nested_by_tag" (Union_tagged_with_inline_union.t)
    end
    let () = seal t
  end

    (* Enum *)
    module M___bindomando_enum_17 = struct
      include M___bindomando_enum_17
      (** @inline *)
    end

  module M___bindomando_union_21 = struct
    (* model Union 21 *)
    type t = M___bindomando_union_21.t
    let t : t union typ = M___bindomando_union_21.t
    module Field_types = struct
    end
    module Fields = struct
      let array = F.field t "array" (array 2 (int))
    end
    let () = seal t
  end

  module Union_tagged_with_typedef_tag = struct
    (* model Union 24 *)
    type t = Union_tagged_with_typedef_tag.t
    let t : t union typ = Union_tagged_with_typedef_tag.t
    module Tagged_with_typedef_typedef = struct
      type t = Tagged_with_typedef_typedef.t
      let t = Tagged_with_typedef_typedef.t
    end
    module Field_types = struct
    end
    module Fields = struct
      let field = F.field t "field" (int)
    end
    let () = seal t
  end
  module Tagged_with_typedef_typedef = Union_tagged_with_typedef_tag.Tagged_with_typedef_typedef

  module Union_tagged_with_typedef_predeclared = struct
    (* model Union 26 *)
    type t = Union_tagged_with_typedef_predeclared.t
    let t : t union typ = Union_tagged_with_typedef_predeclared.t
    module Then_typedefed = struct
      type t = Then_typedefed.t
      let t = Then_typedefed.t
    end
    module Field_types = struct
    end
    module Fields = struct
      let field = F.field t "field" (int)
    end
    let () = seal t
  end
  module Then_typedefed = Union_tagged_with_typedef_predeclared.Then_typedefed

  module Union_tag_declared_then_typedef_then_fields = struct
    (* model Union 28 *)
    type t = Union_tag_declared_then_typedef_then_fields.t
    let t : t union typ = Union_tag_declared_then_typedef_then_fields.t
    module Field_types = struct
    end
    module Fields = struct
      let field = F.field t "field" (int)
    end
    let () = seal t
  end

  module Union_tag_declared_then_tyedpef_then_fields = struct
    (* model Union 29 *)
    type t = Union_tag_declared_then_tyedpef_then_fields.t
    let t : t union typ = Union_tag_declared_then_tyedpef_then_fields.t
    module Tag_declared_then_tyedpef_then_fields_typedef = struct
      type t = Tag_declared_then_tyedpef_then_fields_typedef.t
      let t = Tag_declared_then_tyedpef_then_fields_typedef.t
    end
    module Field_types = struct
    end
  end
  module Tag_declared_then_tyedpef_then_fields_typedef = Union_tag_declared_then_tyedpef_then_fields.Tag_declared_then_tyedpef_then_fields_typedef

  module Anonymous_union_typedef = struct
    (* model Union 22 *)
    type _t = Anonymous_union_typedef._t
    let _t : _t union typ = Anonymous_union_typedef._t

    type t = Anonymous_union_typedef.t
    let t : t typ = Anonymous_union_typedef.t
    module Field_types = struct
    end
    module Fields = struct
      let field = F.field t "field" (int)
    end
    let () = seal t
  end(* declarations *)
end