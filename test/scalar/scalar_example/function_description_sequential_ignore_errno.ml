[@@@warning "-33"]


open Types_generated
open Ctypes
open Stubs

(* concurrency_policy = sequential *)
(* errno_policy = ignore_errno *)

module Functions (Foreign : Ctypes.FOREIGN) = struct

  module F = struct
    include Foreign
    let ptr = Ctypes.ptr
    let static_funptr = Ctypes.static_funptr
  end

  open F
  
end
