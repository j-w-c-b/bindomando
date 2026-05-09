[@@@warning "-33"]

open Stubs





open Ctypes

module Types (F : Ctypes.TYPE) = struct
  open F
  (* Declarations of types *)
  module Type_declarations = struct

    

    (** @canonical function_example.Types.Function_pointer_10 *)
    module Function_pointer_10 = struct
      type f = int -> int
      type t = f static_funptr

      let f : f fn = int @-> returning (int)
      let t : t typ = F.static_funptr f
    end
  end

  open Type_declarations

  (* Definitions of types *)
  (* Function pointer *)
  module Function_pointer_10 = struct
    type f = int -> int
    let f : f fn = int @-> returning (int)

    type t = f Ctypes.static_funptr
    let t : t typ = F.static_funptr f
  end
    (* declarations *)
end