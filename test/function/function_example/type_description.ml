[@@@warning "-33"]

open Stubs





open Ctypes

module Types (F : Ctypes.TYPE) = struct
  open F
  (* Declarations of types *)
  module Type_declarations = struct

    

    (** @canonical Function_example.Flag *)
    module Flag = struct

      module Variants = struct
        type t =
        | E1
        | E2
      end

      module Enumerations = struct
        let e1 : int64 const = constant {|e1|} int64_t
        let e2 : int64 const = constant {|e2|} int64_t
      end

      include Variants (** @inline *)

      let enumerations : (t * int64 const) list = [
        (Variants.E1, Enumerations.e1);
        (Variants.E2, Enumerations.e2);
      ]
        let t : t typ = enum {|flag|} ~typedef:true enumerations
    end

    

    (** @canonical Function_example.Function_pointer_641 *)
    module Function_pointer_641 = struct
      type f = int -> int
      type t = f static_funptr

      let f : f fn = int @-> returning (int)
      let t : t typ = F.static_funptr f
    end
  end

  open Type_declarations

  (* Definitions of types *)

    (* Enum *)
    module Flag = struct
      include Flag
      (** @inline *)
    end
  (* Function pointer *)
  module Function_pointer_641 = struct
    type f = int -> int
    let f : f fn = int @-> returning (int)

    type t = f Ctypes.static_funptr
    let t : t typ = F.static_funptr f
  end
    (* declarations *)
end