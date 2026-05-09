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
  

  let fn_variadic_print_format = foreign "fn_variadic_print_format" (string @-> string @-> returning (int))

  let fn_with_fn_pointer_arg = foreign "fn_with_fn_pointer_arg" (Function_pointer_10.t @-> returning (int))

  let fn_with_named_arg = foreign "fn_with_named_arg" (int @-> returning (int))

  let fn_with_pointer_arg = foreign "fn_with_pointer_arg" (F.ptr (int) @-> returning (int))

  let fn_with_qualified_arg = foreign "fn_with_qualified_arg" (int @-> returning (int))

  let fn_with_string = foreign "fn_with_string" (F.ptr (const (char)) @-> returning (int))

  let fn_with_unnamed_arg = foreign "fn_with_unnamed_arg" (int @-> returning (int))

  let simple_fn = foreign "simple_fn" (void @-> returning (int))

  let simple_fn_no_explicit_void = foreign "simple_fn_no_explicit_void" (void @-> returning (int))
end
