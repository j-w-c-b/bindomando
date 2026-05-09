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
  

  let fn_expecting_nonnull_string = foreign "fn_expecting_nonnull_string" (string @-> returning (int))

  let fn_returning_enum_flag = foreign "fn_returning_enum_flag" (int @-> returning (int))

  let fn_variadic_print_format = foreign "fn_variadic_print_format" (string @-> string @-> returning (int))

  let fn_with_array_arg = foreign "fn_with_array_arg" (F.ptr (const (int)) @-> size_t @-> returning (int))

  let fn_with_bool_array_and_string_arg = foreign "fn_with_bool_array_and_string_arg" (F.ptr (const (bool)) @-> size_t @-> string_opt @-> returning (bool))

  let fn_with_enum_flag = foreign "fn_with_enum_flag" (int @-> returning (int))

  let fn_with_fn_pointer_arg = foreign "fn_with_fn_pointer_arg" (Function_pointer_641.t @-> returning (int))

  let fn_with_named_arg = foreign "fn_with_named_arg" (int @-> returning (int))

  let fn_with_pointer_arg = foreign "fn_with_pointer_arg" (F.ptr (int) @-> returning (int))

  let fn_with_qualified_arg = foreign "fn_with_qualified_arg" (int @-> returning (int))

  let fn_with_string = foreign "fn_with_string" (string_opt @-> returning (int))

  let fn_with_unnamed_arg = foreign "fn_with_unnamed_arg" (int @-> returning (int))

  let simple_fn = foreign "simple_fn" (void @-> returning (int))

  let simple_fn_no_explicit_void = foreign "simple_fn_no_explicit_void" (void @-> returning (int))
end
