[@@@warning "-33"]


open Types_generated
open Ctypes
open Stubs

(* concurrency_policy = lwt_jobs *)
(* errno_policy = return_errno *)

module Functions (Foreign : Ctypes.FOREIGN) = struct
  open Lwt

  module F = struct
    include Foreign
    let ptr = Ctypes.ptr
    let static_funptr = Ctypes.static_funptr
  end

  open F
  

  let fn_lwt_job_setting_errno = foreign "fn_lwt_job_setting_errno" (void @-> returning (int))

  let fn_lwt_job_variadic_print_format_setting_errno = foreign "fn_lwt_job_variadic_print_format_setting_errno" (string @-> string @-> returning (int))

  let fn_lwt_jobs_returning_enum_flag_setting_errno = foreign "fn_lwt_jobs_returning_enum_flag_setting_errno" (int @-> returning (int))
end
