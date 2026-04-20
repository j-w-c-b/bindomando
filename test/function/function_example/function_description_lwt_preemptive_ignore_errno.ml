[@@@warning "-33"]

open Types_generated
open Ctypes
open Stubs

(* concurrency_policy = lwt_preemptive *)
(* errno_policy = ignore_errno *)

module Functions (Foreign : Ctypes.FOREIGN) = struct
  open Lwt

  module F = struct
    include Foreign

    let ptr = Ctypes.ptr
    let static_funptr = Ctypes.static_funptr
  end

  open F

  let fn_lwt_preemptive = foreign "fn_lwt_preemptive" (void @-> returning int)

  let fn_lwt_preemptive_variadic_print_format =
    foreign "fn_lwt_preemptive_variadic_print_format"
      (string @-> string @-> returning int)
end
