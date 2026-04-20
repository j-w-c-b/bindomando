[@@@warning "-33"]

open Stubs
open Ctypes

module Types (F : Ctypes.TYPE) = struct
  open F

  (* Declarations of types *)
  module Type_declarations = struct
    (** @canonical enum_example.Types.M___bindomando_enum_1 *)
    module M___bindomando_enum_1 = struct
      module Variants = struct
        type t =
          | Anon1
          | Anon2
          | Anon3
      end

      module Enumerations = struct
        let anon1 : int64 const = constant {|anon1|} int64_t
        let anon2 : int64 const = constant {|anon2|} int64_t
        let anon3 : int64 const = constant {|anon3|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Anon1, Enumerations.anon1);
          (Variants.Anon2, Enumerations.anon2);
          (Variants.Anon3, Enumerations.anon3);
        ]

      let t : t typ = enum {|__bindomando_enum_1|} enumerations
    end

    (** @canonical enum_example.Types.Enum_tagged *)
    module Enum_tagged = struct
      module Variants = struct
        type t =
          | Tagged1
          | Tagged2
          | Tagged3
      end

      module Enumerations = struct
        let tagged1 : int64 const = constant {|tagged1|} int64_t
        let tagged2 : int64 const = constant {|tagged2|} int64_t
        let tagged3 : int64 const = constant {|tagged3|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Tagged1, Enumerations.tagged1);
          (Variants.Tagged2, Enumerations.tagged2);
          (Variants.Tagged3, Enumerations.tagged3);
        ]

      let t : t typ = enum {|tagged|} enumerations
    end

    (** @canonical enum_example.Types.Enum_typedef_tag *)
    module Enum_typedef_tag = struct
      module Variants = struct
        type t = Ttagged1
      end

      module Enumerations = struct
        let ttagged1 : int64 const = constant {|ttagged1|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [ (Variants.Ttagged1, Enumerations.ttagged1) ]

      let t : t typ = enum {|typedef_tag|} enumerations
    end

    (** @canonical enum_example.Types.Tanon *)
    module Tanon = struct
      module Variants = struct
        type t =
          | Tanon1
          | Tanon2
          | Tanon3
          | Tanon4
      end

      module Enumerations = struct
        let tanon1 : int64 const = constant {|tanon1|} int64_t
        let tanon2 : int64 const = constant {|tanon2|} int64_t
        let tanon3 : int64 const = constant {|tanon3|} int64_t
        let tanon4 : int64 const = constant {|tanon4|} int64_t
      end

      include Variants
      (** @inline *)

      let enumerations : (t * int64 const) list =
        [
          (Variants.Tanon1, Enumerations.tanon1);
          (Variants.Tanon2, Enumerations.tanon2);
          (Variants.Tanon3, Enumerations.tanon3);
          (Variants.Tanon4, Enumerations.tanon4);
        ]

      let t : t typ = enum {|tanon|} ~typedef:true enumerations
    end

    (** @canonical enum_example.Types.Typedefed_enum *)
    module Typedefed_enum = struct
      type t = Enum_typedef_tag.t

      let t : t typ = Enum_typedef_tag.t
    end
  end

  open Type_declarations

  (* Definitions of types *)

  (* Enum *)
  module M___bindomando_enum_1 = struct
    include M___bindomando_enum_1
    (** @inline *)
  end

  (* Enum *)
  module Enum_tagged = struct
    include Enum_tagged
    (** @inline *)
  end

  (* Enum *)
  module Enum_typedef_tag = struct
    include Enum_typedef_tag
    (** @inline *)
  end

  (* Enum *)
  module Tanon = struct
    include Tanon
    (** @inline *)
  end

  module Typedefed_enum = struct
    include Enum_typedef_tag
    (** @inline *)
  end
  (* declarations *)
end
