 [@@@warning "-33"]
open Ctypes

module Bindomando_C = Bindomando_C

open (struct module F = Ctypes end)

open Bindomando_C.Types



  module Struct_tag_no_fields = struct
    type t = Struct_tag_no_fields.t
    let t : t structure typ = Struct_tag_no_fields.t

    module Field_types = struct
    end
  end

  module Struct_tag_predeclared_with_fields = struct
    type t = Struct_tag_predeclared_with_fields.t
    let t : t structure typ = Struct_tag_predeclared_with_fields.t

    module Field_types = struct
    end
    module Fields = struct
      include Struct_tag_predeclared_with_fields.Fields
    end
    

    let make field = 
      let this = make t in
      setf this Fields.field field;
      this

    module Get = struct

      let field this = getf this Fields.field
    end

    module Set = struct

      let field this value =
        setf this Fields.field value
    end
  end

  module Struct_tagged_with_fields = struct
    type t = Struct_tagged_with_fields.t
    let t : t structure typ = Struct_tagged_with_fields.t

    module Field_types = struct
    end
    module Fields = struct
      include Struct_tagged_with_fields.Fields
    end
    

    let make field = 
      let this = make t in
      setf this Fields.field field;
      this

    module Get = struct

      let field this = getf this Fields.field
    end

    module Set = struct

      let field this value =
        setf this Fields.field value
    end
  end

  module Struct_tagged_with_tagged_field = struct
    type t = Struct_tagged_with_tagged_field.t
    let t : t structure typ = Struct_tagged_with_tagged_field.t

    module Field_types = struct
    end
    module Fields = struct
      include Struct_tagged_with_tagged_field.Fields
    end
    

    let make ptr = 
      let this = make t in
      setf this Fields.ptr ptr;
      (* FIXME: keep pointer "ptr" alive until replaced *)
      this

    module Get = struct

      let ptr this = getf this Fields.ptr
    end

    module Set = struct

      let ptr this value =
        (* FIXME: keep this pointer alive until replaced *)
        setf this Fields.ptr value
    end
  end

  module Struct_tagged_with_inline_enum_field = struct
    type t = Struct_tagged_with_inline_enum_field.t
    let t : t structure typ = Struct_tagged_with_inline_enum_field.t

    module Field_types = struct
      module Size = struct
        include M___bindomando_enum_8
      end
    end
    module Fields = struct
      include Struct_tagged_with_inline_enum_field.Fields
    end
    

    let make size = 
      let this = make t in
      setf this Fields.size size;
      this

    module Get = struct

      let size this = getf this Fields.size
    end

    module Set = struct

      let size this value =
        setf this Fields.size value
    end
  end
  module M___bindomando_enum_8 = struct
    include M___bindomando_enum_8
  end

  module Struct_tagged_with_inline_fn_ptr = struct
    type t = Struct_tagged_with_inline_fn_ptr.t
    let t : t structure typ = Struct_tagged_with_inline_fn_ptr.t

    module Field_types = struct
      module Fun = struct
        type f = Struct_tagged_with_inline_fn_ptr.t structure ptr -> int
        let f : f fn = F.ptr (Struct_tagged_with_inline_fn_ptr.t) @-> returning (int)

        type t = f Ctypes.static_funptr
        let t : t typ = F.static_funptr f
      end
    end
    module Fields = struct
      include Struct_tagged_with_inline_fn_ptr.Fields
    end
    

    let make fun_ = 
      let this = make t in
      setf this Fields.fun_ fun_;
      (* FIXME: keep pointer "fun_" alive until replaced *)
      this

    module Get = struct

      let fun_ this = getf this Fields.fun_
    end

    module Set = struct

      let fun_ this value =
        (* FIXME: keep this pointer alive until replaced *)
        setf this Fields.fun_ value
    end
  end

  module Struct_tagged_with_inline_struct = struct
    type t = Struct_tagged_with_inline_struct.t
    let t : t structure typ = Struct_tagged_with_inline_struct.t

    module Field_types = struct
    end
    module Fields = struct
      include Struct_tagged_with_inline_struct.Fields
    end
    

    let make nested_with_array = 
      let this = make t in
      setf this Fields.nested_with_array nested_with_array;
      this

    module Get = struct

      let nested_with_array this = getf this Fields.nested_with_array
    end

    module Set = struct

      let nested_with_array this value =
        setf this Fields.nested_with_array value
    end
  end

  module M___bindomando_struct_14 = struct
    type t = M___bindomando_struct_14.t
    let t : t structure typ = M___bindomando_struct_14.t

    module Field_types = struct
    end
    module Fields = struct
      include M___bindomando_struct_14.Fields
    end
    

    let make array = 
      let this = make t in
      setf this Fields.array array;
      this

    module Get = struct

      let array this = getf this Fields.array
    end

    module Set = struct

      let array this value =
        setf this Fields.array value
    end
  end

  module Struct_tagged_with_everything = struct
    type t = Struct_tagged_with_everything.t
    let t : t structure typ = Struct_tagged_with_everything.t

    module Field_types = struct
      module Size = struct
        include M___bindomando_enum_17
      end
      module Fun = struct
        type f = Struct_tagged_with_inline_fn_ptr.t structure ptr -> int
        let f : f fn = F.ptr (Struct_tagged_with_inline_fn_ptr.t) @-> returning (int)

        type t = f Ctypes.static_funptr
        let t : t typ = F.static_funptr f
      end
    end
    module Fields = struct
      include Struct_tagged_with_everything.Fields
    end
    

    let make field size fun_ nested_with_array nested_by_tag = 
      let this = make t in
      setf this Fields.field field;
      setf this Fields.size size;
      setf this Fields.fun_ fun_;
      setf this Fields.nested_with_array nested_with_array;
      setf this Fields.nested_by_tag nested_by_tag;
      (* FIXME: keep pointer "fun_" alive until replaced *)
      this

    module Get = struct

      let field this = getf this Fields.field

      let size this = getf this Fields.size

      let fun_ this = getf this Fields.fun_

      let nested_with_array this = getf this Fields.nested_with_array

      let nested_by_tag this = getf this Fields.nested_by_tag
    end

    module Set = struct

      let field this value =
        setf this Fields.field value

      let size this value =
        setf this Fields.size value

      let fun_ this value =
        (* FIXME: keep this pointer alive until replaced *)
        setf this Fields.fun_ value

      let nested_with_array this value =
        setf this Fields.nested_with_array value

      let nested_by_tag this value =
        setf this Fields.nested_by_tag value
    end
  end
  module M___bindomando_enum_17 = struct
    include M___bindomando_enum_17
  end

  module M___bindomando_struct_21 = struct
    type t = M___bindomando_struct_21.t
    let t : t structure typ = M___bindomando_struct_21.t

    module Field_types = struct
    end
    module Fields = struct
      include M___bindomando_struct_21.Fields
    end
    

    let make array = 
      let this = make t in
      setf this Fields.array array;
      this

    module Get = struct

      let array this = getf this Fields.array
    end

    module Set = struct

      let array this value =
        setf this Fields.array value
    end
  end

  module Struct_tagged_with_typedef_tag = struct
    type t = Struct_tagged_with_typedef_tag.t
    let t : t structure typ = Struct_tagged_with_typedef_tag.t

    module Field_types = struct
    end
    module Fields = struct
      include Struct_tagged_with_typedef_tag.Fields
    end
    

    let make field = 
      let this = make t in
      setf this Fields.field field;
      this

    module Get = struct

      let field this = getf this Fields.field
    end

    module Set = struct

      let field this value =
        setf this Fields.field value
    end
  end

  module Struct_tagged_with_typedef_predeclared = struct
    type t = Struct_tagged_with_typedef_predeclared.t
    let t : t structure typ = Struct_tagged_with_typedef_predeclared.t

    module Field_types = struct
    end
    module Fields = struct
      include Struct_tagged_with_typedef_predeclared.Fields
    end
    

    let make field = 
      let this = make t in
      setf this Fields.field field;
      this

    module Get = struct

      let field this = getf this Fields.field
    end

    module Set = struct

      let field this value =
        setf this Fields.field value
    end
  end

  module Struct_tag_declared_then_typedef_then_fields = struct
    type t = Struct_tag_declared_then_typedef_then_fields.t
    let t : t structure typ = Struct_tag_declared_then_typedef_then_fields.t

    module Field_types = struct
    end
    module Fields = struct
      include Struct_tag_declared_then_typedef_then_fields.Fields
    end
    

    let make field = 
      let this = make t in
      setf this Fields.field field;
      this

    module Get = struct

      let field this = getf this Fields.field
    end

    module Set = struct

      let field this value =
        setf this Fields.field value
    end
  end

  module Struct_tag_declared_then_tyedpef_then_fields = struct
    type t = Struct_tag_declared_then_tyedpef_then_fields.t
    let t : t structure typ = Struct_tag_declared_then_tyedpef_then_fields.t

    module Field_types = struct
    end
  end

  module Anonymous_struct_typedef = struct
    type t = Anonymous_struct_typedef.t
    let t : t typ = Anonymous_struct_typedef.t

    module Field_types = struct
    end
    module Fields = struct
      include Anonymous_struct_typedef.Fields
    end
    

    let make field = 
      let this = make t in
      setf this Fields.field field;
      this

    module Get = struct

      let field this = getf this Fields.field
    end

    module Set = struct

      let field this value =
        setf this Fields.field value
    end
  end

  module Tagged_with_typedef_typedef = struct
    include Tagged_with_typedef_typedef

    module Field_types = Struct_tagged_with_typedef_tag.Field_types
    module Fields = Struct_tagged_with_typedef_tag.Fields

    

    let make field = 
      let this = make t in
      setf this Fields.field field;
      this

    module Get = struct

      let field this = getf this Fields.field
    end

    module Set = struct

      let field this value =
        setf this Fields.field value
    end

  end

  module Then_typedefed = struct
    include Then_typedefed

    module Field_types = Struct_tagged_with_typedef_predeclared.Field_types
    module Fields = Struct_tagged_with_typedef_predeclared.Fields

    

    let make field = 
      let this = make t in
      setf this Fields.field field;
      this

    module Get = struct

      let field this = getf this Fields.field
    end

    module Set = struct

      let field this value =
        setf this Fields.field value
    end

  end

  module Tag_declared_then_tyedpef_then_fields_typedef = struct
    include Tag_declared_then_tyedpef_then_fields_typedef

  end

(* Function parameter types *)
open Bindomando_C.Functions_sequential_ignore_errno

(* Functions *)

(* Constants *)
include Bindomando_C.Constants

let big = Bindomando_C.Types.M___bindomando_enum_8.Enumerations.big

let small = Bindomando_C.Types.M___bindomando_enum_8.Enumerations.small

let big2 = Bindomando_C.Types.M___bindomando_enum_17.Enumerations.big2

let small2 = Bindomando_C.Types.M___bindomando_enum_17.Enumerations.small2