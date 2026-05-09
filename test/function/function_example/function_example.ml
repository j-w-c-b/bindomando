 [@@@warning "-33"]
open Lwt
open Ctypes

module Bindomando_C = Bindomando_C

open (struct module F = Ctypes end)

open Bindomando_C.Types


  module Flag : sig
    include module type of Flag

    include Bindomando_types.Flag_enum.FLAG_ENUM
      with type t = t
      and type u = int
  end =
    (struct

      include Flag

      module S = struct
        include Flag
        open Flag.Enumerations
        module Underlying_type = Int
        let values =
        [
          (E1, Int64.to_int  e1);
          (E2, Int64.to_int  e2);
        ]
      end

      include Bindomando_types.Flag_enum.Make (S)

  end)

  module Function_pointer_641 = struct
    include Function_pointer_641

    module Ptr = (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
  end

(* Function parameter types *)

module Function_fn_expecting_nonnull_string = struct
  module P = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_lwt_job = struct
end

module Function_fn_lwt_job_setting_errno = struct
end

module Function_fn_lwt_job_variadic_print_format = struct
  module Fmt = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Vararg = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_lwt_job_variadic_print_format_setting_errno = struct
  module Fmt = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Vararg = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_lwt_jobs_returning_enum_flag = struct
  module F = struct
    include Flag
  end
end

module Function_fn_lwt_jobs_returning_enum_flag_setting_errno = struct
  module F = struct
    include Flag
  end
end

module Function_fn_lwt_preemptive = struct
end

module Function_fn_lwt_preemptive_setting_errno = struct
end

module Function_fn_lwt_preemptive_variadic_print_format = struct
  module Fmt = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Vararg = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_lwt_preemptive_variadic_print_format_setting_errno = struct
  module Fmt = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Vararg = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_returning_enum_flag = struct
  module F = struct
    include Flag
  end
end

module Function_fn_setting_errno = struct
end

module Function_fn_variadic_print_format = struct
  module Fmt = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Vararg = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_variadic_print_format_setting_errno = struct
  module Fmt = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Vararg = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_array_arg = struct
  module P = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Count = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_array_arg_setting_errno = struct
  module P = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Count = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_bool_array_and_string_arg = struct
  module P = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Count = struct
    let read = Fun.id
    let write = Fun.id
  end
  module Str = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_enum_flag = struct
  module F = struct
    include Flag
  end
end

module Function_fn_with_enum_flag_setting_errno = struct
  module F = struct
    include Flag
  end
end

module Function_fn_with_fn_pointer_arg = struct
  module Fn = struct
    include Function_pointer_641
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_named_arg = struct
  module I = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_pointer_arg = struct
  module I = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_qualified_arg = struct
  module I = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_string = struct
  module Some_str = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_fn_with_unnamed_arg = struct
  module Param_0 = struct
    let read = Fun.id
    let write = Fun.id
  end
end

module Function_simple_fn = struct
end

module Function_simple_fn_no_explicit_void = struct
end
open Bindomando_C.Functions_lwt_preemptive_return_errno
open Bindomando_C.Functions_lwt_preemptive_ignore_errno
open Bindomando_C.Functions_lwt_jobs_return_errno
open Bindomando_C.Functions_lwt_jobs_ignore_errno
open Bindomando_C.Functions_sequential_return_errno
open Bindomando_C.Functions_sequential_ignore_errno

(* Functions *)

let fn_expecting_nonnull_string p = (fn_expecting_nonnull_string p)

let fn_lwt_job () = (fn_lwt_job ()).lwt

let fn_lwt_job_setting_errno () = Lwt.bind(fn_lwt_job_setting_errno ()).lwt (fun (res, errno) -> Lwt.return (res, (Signed.SInt.to_int errno)))

let fn_lwt_job_variadic_print_format fmt vararg = (fn_lwt_job_variadic_print_format fmt vararg).lwt

let fn_lwt_job_variadic_print_format fmt = Format.kasprintf (fn_lwt_job_variadic_print_format "%s") fmt

let fn_lwt_job_variadic_print_format_setting_errno fmt vararg = Lwt.bind(fn_lwt_job_variadic_print_format_setting_errno fmt vararg).lwt (fun (res, errno) -> Lwt.return (res, (Signed.SInt.to_int errno)))

let fn_lwt_job_variadic_print_format_setting_errno fmt = Format.kasprintf (fn_lwt_job_variadic_print_format_setting_errno "%s") fmt

let fn_lwt_jobs_returning_enum_flag f = (fn_lwt_jobs_returning_enum_flag f).lwt

let fn_lwt_jobs_returning_enum_flag f = (fn_lwt_jobs_returning_enum_flag (Flag.write f))|> Lwt.map(Flag.read)

let fn_lwt_jobs_returning_enum_flag_setting_errno f = Lwt.bind(fn_lwt_jobs_returning_enum_flag_setting_errno f).lwt (fun (res, errno) -> Lwt.return (res, (Signed.SInt.to_int errno)))

let fn_lwt_jobs_returning_enum_flag_setting_errno f = (fn_lwt_jobs_returning_enum_flag_setting_errno (Flag.write f))|> Lwt.map(fun (res, errno) -> Flag.read res, errno)

let fn_lwt_preemptive () = (fn_lwt_preemptive ()).lwt

let fn_lwt_preemptive_setting_errno () = Lwt.bind(fn_lwt_preemptive_setting_errno ()).lwt (fun (res, errno) -> Lwt.return (res, (Signed.SInt.to_int errno)))

let fn_lwt_preemptive_variadic_print_format fmt vararg = (fn_lwt_preemptive_variadic_print_format fmt vararg).lwt

let fn_lwt_preemptive_variadic_print_format fmt = Format.kasprintf (fn_lwt_preemptive_variadic_print_format "%s") fmt

let fn_lwt_preemptive_variadic_print_format_setting_errno fmt vararg = Lwt.bind(fn_lwt_preemptive_variadic_print_format_setting_errno fmt vararg).lwt (fun (res, errno) -> Lwt.return (res, (Signed.SInt.to_int errno)))

let fn_lwt_preemptive_variadic_print_format_setting_errno fmt = Format.kasprintf (fn_lwt_preemptive_variadic_print_format_setting_errno "%s") fmt

let fn_returning_enum_flag f = (fn_returning_enum_flag f)

let fn_returning_enum_flag f = (fn_returning_enum_flag (Flag.write f))|>(Flag.read)

let fn_setting_errno () = (fn_setting_errno ()) |> (fun (res, errno) -> (res, (Signed.SInt.to_int errno)))

let fn_variadic_print_format fmt vararg = (fn_variadic_print_format fmt vararg)

let fn_variadic_print_format fmt = Format.kasprintf (fn_variadic_print_format "%s") fmt

let fn_variadic_print_format_setting_errno fmt vararg = (fn_variadic_print_format_setting_errno fmt vararg) |> (fun (res, errno) -> (res, (Signed.SInt.to_int errno)))

let fn_variadic_print_format_setting_errno fmt = Format.kasprintf (fn_variadic_print_format_setting_errno "%s") fmt

let fn_with_array_arg p count = (fn_with_array_arg p count)

let fn_with_array_arg p = (fn_with_array_arg (CArray.start (CArray.of_list (int) p))
(Unsigned.Size_t.of_int (List.length p)))|>(Fun.id)

let fn_with_array_arg_setting_errno p count = (fn_with_array_arg_setting_errno p count) |> (fun (res, errno) -> (res, (Signed.SInt.to_int errno)))

let fn_with_array_arg_setting_errno p = (fn_with_array_arg_setting_errno (CArray.start (CArray.of_list (int) p))
(Unsigned.Size_t.of_int (List.length p)))|>(fun (res, errno) -> Fun.id res, errno)

let fn_with_bool_array_and_string_arg p count str = (fn_with_bool_array_and_string_arg p count str)

let fn_with_bool_array_and_string_arg p
str = (fn_with_bool_array_and_string_arg (CArray.start (CArray.of_list (bool) p))
(Unsigned.Size_t.of_int (List.length p))
str)|>(Fun.id)

let fn_with_enum_flag f = (fn_with_enum_flag f)

let fn_with_enum_flag f = (fn_with_enum_flag (Flag.write f))|>(Fun.id)

let fn_with_enum_flag_setting_errno f = (fn_with_enum_flag_setting_errno f) |> (fun (res, errno) -> (res, (Signed.SInt.to_int errno)))

let fn_with_enum_flag_setting_errno f = (fn_with_enum_flag_setting_errno (Flag.write f))|>(fun (res, errno) -> Fun.id res, errno)

let fn_with_fn_pointer_arg fn = (fn_with_fn_pointer_arg fn)

let fn_with_named_arg i = (fn_with_named_arg i)

let fn_with_pointer_arg i = (fn_with_pointer_arg i)

let fn_with_qualified_arg i = (fn_with_qualified_arg i)

let fn_with_string some_str = (fn_with_string some_str)

let fn_with_unnamed_arg param_0 = (fn_with_unnamed_arg param_0)

let simple_fn () = (simple_fn ())

let simple_fn_no_explicit_void () = (simple_fn_no_explicit_void ())

(* Constants *)
include Bindomando_C.Constants

let e1 = Bindomando_C.Types.Flag.Enumerations.e1

let e2 = Bindomando_C.Types.Flag.Enumerations.e2