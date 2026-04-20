[@@@warning "-33"]

open Lwt
open Ctypes

(**/**)

module Bindomando_C = Bindomando_C

(**/**)

open struct
  module F = Ctypes
end

open Bindomando_C.Types

module Function_pointer_10 = struct
  include Function_pointer_10
  (** @inline *)

  module Ptr =
    (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
end

module Function_fn_lwt_job = struct end
module Function_fn_lwt_job_setting_errno = struct end
module Function_fn_lwt_job_variadic_print_format = struct end
module Function_fn_lwt_job_variadic_print_format_setting_errno = struct end
module Function_fn_lwt_preemptive = struct end
module Function_fn_lwt_preemptive_setting_errno = struct end
module Function_fn_lwt_preemptive_variadic_print_format = struct end

module Function_fn_lwt_preemptive_variadic_print_format_setting_errno = struct end

module Function_fn_setting_errno = struct end
module Function_fn_variadic_print_format = struct end
module Function_fn_variadic_print_format_setting_errno = struct end

module Function_fn_with_fn_pointer_arg = struct
  module Fn = Function_pointer_10
end

module Function_fn_with_named_arg = struct end
module Function_fn_with_pointer_arg = struct end
module Function_fn_with_qualified_arg = struct end
module Function_fn_with_string = struct end
module Function_fn_with_unnamed_arg = struct end
module Function_simple_fn = struct end
module Function_simple_fn_no_explicit_void = struct end
open Bindomando_C.Functions_lwt_preemptive_return_errno
open Bindomando_C.Functions_lwt_preemptive_ignore_errno
open Bindomando_C.Functions_lwt_jobs_return_errno
open Bindomando_C.Functions_lwt_jobs_ignore_errno
open Bindomando_C.Functions_sequential_return_errno
open Bindomando_C.Functions_sequential_ignore_errno

let fn_lwt_job param_0 = (fn_lwt_job param_0).lwt

let fn_lwt_job_setting_errno param_0 =
  Lwt.bind (fn_lwt_job_setting_errno param_0).lwt (fun (res, errno) ->
      Lwt.return (res, Signed.SInt.to_int errno))

let fn_lwt_job_variadic_print_format fmt vararg =
  (fn_lwt_job_variadic_print_format fmt vararg).lwt

let fn_lwt_job_variadic_print_format fmt =
  Format.kasprintf (fn_lwt_job_variadic_print_format "%s") fmt

let fn_lwt_job_variadic_print_format_setting_errno fmt vararg =
  Lwt.bind (fn_lwt_job_variadic_print_format_setting_errno fmt vararg).lwt
    (fun (res, errno) -> Lwt.return (res, Signed.SInt.to_int errno))

let fn_lwt_job_variadic_print_format_setting_errno fmt =
  Format.kasprintf (fn_lwt_job_variadic_print_format_setting_errno "%s") fmt

let fn_lwt_preemptive param_0 = (fn_lwt_preemptive param_0).lwt

let fn_lwt_preemptive_setting_errno param_0 =
  Lwt.bind (fn_lwt_preemptive_setting_errno param_0).lwt (fun (res, errno) ->
      Lwt.return (res, Signed.SInt.to_int errno))

let fn_lwt_preemptive_variadic_print_format fmt vararg =
  (fn_lwt_preemptive_variadic_print_format fmt vararg).lwt

let fn_lwt_preemptive_variadic_print_format fmt =
  Format.kasprintf (fn_lwt_preemptive_variadic_print_format "%s") fmt

let fn_lwt_preemptive_variadic_print_format_setting_errno fmt vararg =
  Lwt.bind
    (fn_lwt_preemptive_variadic_print_format_setting_errno fmt vararg).lwt
    (fun (res, errno) -> Lwt.return (res, Signed.SInt.to_int errno))

let fn_lwt_preemptive_variadic_print_format_setting_errno fmt =
  Format.kasprintf
    (fn_lwt_preemptive_variadic_print_format_setting_errno "%s")
    fmt

let fn_setting_errno param_0 =
  fn_setting_errno param_0 |> fun (res, errno) -> (res, Signed.SInt.to_int errno)

let fn_variadic_print_format fmt vararg = fn_variadic_print_format fmt vararg

let fn_variadic_print_format fmt =
  Format.kasprintf (fn_variadic_print_format "%s") fmt

let fn_variadic_print_format_setting_errno fmt vararg =
  fn_variadic_print_format_setting_errno fmt vararg
  |> fun (res, errno) -> (res, Signed.SInt.to_int errno)

let fn_variadic_print_format_setting_errno fmt =
  Format.kasprintf (fn_variadic_print_format_setting_errno "%s") fmt

let fn_with_fn_pointer_arg fn = fn_with_fn_pointer_arg fn
let fn_with_named_arg i = fn_with_named_arg i
let fn_with_pointer_arg i = fn_with_pointer_arg i
let fn_with_qualified_arg i = fn_with_qualified_arg i
let fn_with_string some_str = fn_with_string some_str
let fn_with_unnamed_arg param_0 = fn_with_unnamed_arg param_0
let simple_fn param_0 = simple_fn param_0
let simple_fn_no_explicit_void () = simple_fn_no_explicit_void ()

include Bindomando_C.Constants
