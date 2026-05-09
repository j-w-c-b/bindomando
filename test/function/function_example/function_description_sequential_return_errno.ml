[@@@warning "-33"]


open Types_generated
open Ctypes
open Stubs

(* concurrency_policy = sequential *)
(* errno_policy = return_errno *)

module Functions (Foreign : Ctypes.FOREIGN) = struct

  module F = struct
    include Foreign
    let ptr = Ctypes.ptr
    let static_funptr = Ctypes.static_funptr
  end

  open F
  

  let fn_setting_errno = foreign "fn_setting_errno" (void @-> returning (void))

  let fn_variadic_print_format_setting_errno = foreign "fn_variadic_print_format_setting_errno" (string @-> string @-> returning (int))

  let fn_with_array_arg_setting_errno = foreign "fn_with_array_arg_setting_errno" (F.ptr (const (int)) @-> size_t @-> returning (int))

  let fn_with_enum_flag_setting_errno = foreign "fn_with_enum_flag_setting_errno" (int @-> returning (int))
end
