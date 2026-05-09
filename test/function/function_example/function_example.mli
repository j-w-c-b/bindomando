[@@@warning "-33"]

(** {1 function_example} *)

(**/**)
module Bindomando_C = Bindomando_C
(**/**)


open Ctypes
open Bindomando_C.Types

(** {2 Types} *)



  module Function_pointer_10 : sig
    include module type of Function_pointer_10
    (** @inline *)

    module Ptr : sig
      include module type of (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
    end
  end

(* Function parameter types *)

module Function_fn_lwt_job : sig
end

module Function_fn_lwt_job_setting_errno : sig
end

module Function_fn_lwt_job_variadic_print_format : sig
end

module Function_fn_lwt_job_variadic_print_format_setting_errno : sig
end

module Function_fn_lwt_preemptive : sig
end

module Function_fn_lwt_preemptive_setting_errno : sig
end

module Function_fn_lwt_preemptive_variadic_print_format : sig
end

module Function_fn_lwt_preemptive_variadic_print_format_setting_errno : sig
end

module Function_fn_setting_errno : sig
end

module Function_fn_variadic_print_format : sig
end

module Function_fn_variadic_print_format_setting_errno : sig
end

module Function_fn_with_fn_pointer_arg : sig
  module Fn : sig
    include module type of Function_pointer_10
  end
end

module Function_fn_with_named_arg : sig
end

module Function_fn_with_pointer_arg : sig
end

module Function_fn_with_qualified_arg : sig
end

module Function_fn_with_string : sig
end

module Function_fn_with_unnamed_arg : sig
end

module Function_simple_fn : sig
end

module Function_simple_fn_no_explicit_void : sig
end

(** {2 Functions} *)



val fn_lwt_job : unit -> int Lwt.t 
  (**  [fn_lwt_job param_0]*)

val fn_lwt_job_setting_errno : unit -> (int * int) Lwt.t 
  (**  [fn_lwt_job_setting_errno param_0]*)

val fn_lwt_job_variadic_print_format : ('a, Format.formatter, unit,int Lwt.t) format4-> 'a 
  (**  [fn_lwt_job_variadic_print_format fmt vararg]*)

val fn_lwt_job_variadic_print_format_setting_errno : ('a, Format.formatter, unit,(int * int) Lwt.t) format4-> 'a 
  (**  [fn_lwt_job_variadic_print_format_setting_errno fmt vararg]*)

val fn_lwt_preemptive : unit -> int Lwt.t 
  (**  [fn_lwt_preemptive param_0]*)

val fn_lwt_preemptive_setting_errno : unit -> (int * int) Lwt.t 
  (**  [fn_lwt_preemptive_setting_errno param_0]*)

val fn_lwt_preemptive_variadic_print_format : ('a, Format.formatter, unit,int Lwt.t) format4-> 'a 
  (**  [fn_lwt_preemptive_variadic_print_format fmt vararg]*)

val fn_lwt_preemptive_variadic_print_format_setting_errno : ('a, Format.formatter, unit,(int * int) Lwt.t) format4-> 'a 
  (**  [fn_lwt_preemptive_variadic_print_format_setting_errno fmt vararg]*)

val fn_setting_errno : unit -> (unit * int) 
  (**  [fn_setting_errno param_0]*)

val fn_variadic_print_format : ('a, Format.formatter, unit,int) format4-> 'a 
  (**  [fn_variadic_print_format fmt vararg]*)

val fn_variadic_print_format_setting_errno : ('a, Format.formatter, unit,(int * int)) format4-> 'a 
  (**  [fn_variadic_print_format_setting_errno fmt vararg]*)

val fn_with_fn_pointer_arg : Function_pointer_10.t -> int 
  (**  [fn_with_fn_pointer_arg fn]*)

val fn_with_named_arg : int -> int 
  (**  [fn_with_named_arg i]*)

val fn_with_pointer_arg : int ptr -> int 
  (**  [fn_with_pointer_arg i]*)

val fn_with_qualified_arg : int -> int 
  (**  [fn_with_qualified_arg i]*)

val fn_with_string : char ptr -> int 
  (**  [fn_with_string some_str]*)

val fn_with_unnamed_arg : int -> int 
  (**  [fn_with_unnamed_arg param_0]*)

val simple_fn : unit -> int 
  (**  [simple_fn param_0]*)

val simple_fn_no_explicit_void : unit -> int 
  (**  [simple_fn_no_explicit_void ()]*)

(** {2 Constants} *)

include module type of Bindomando_C.Constants (** @inline *)