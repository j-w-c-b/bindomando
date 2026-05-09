[@@@warning "-33"]

(** {1 function_example} *)

(**/**)
module Bindomando_C = Bindomando_C
(**/**)


open Ctypes
open Bindomando_C.Types

(** {2 Types} *)



  (** OCaml Bindings for Type [flag]
  *)
  module Flag : sig

    include module type of Flag (** @inline *)

    module Variants : module type of Flag.Variants

    include Bindomando_types.Flag_enum.FLAG_ENUM
      with type t = t
      and type u = int
  end

  module Function_pointer_641 : sig
    include module type of Function_pointer_641
    (** @inline *)

    module Ptr : sig
      include module type of (val Foreign.dynamic_funptr ~runtime_lock:false ~thread_registration:true f)
    end
  end

(* Function parameter types *)

module Function_fn_expecting_nonnull_string : sig
end

module Function_fn_lwt_job : sig
end

module Function_fn_lwt_job_setting_errno : sig
end

module Function_fn_lwt_job_variadic_print_format : sig
end

module Function_fn_lwt_job_variadic_print_format_setting_errno : sig
end

module Function_fn_lwt_jobs_returning_enum_flag : sig
  module F : sig
    include module type of Flag
  end
end

module Function_fn_lwt_jobs_returning_enum_flag_setting_errno : sig
  module F : sig
    include module type of Flag
  end
end

module Function_fn_lwt_preemptive : sig
end

module Function_fn_lwt_preemptive_setting_errno : sig
end

module Function_fn_lwt_preemptive_variadic_print_format : sig
end

module Function_fn_lwt_preemptive_variadic_print_format_setting_errno : sig
end

module Function_fn_returning_enum_flag : sig
  module F : sig
    include module type of Flag
  end
end

module Function_fn_setting_errno : sig
end

module Function_fn_variadic_print_format : sig
end

module Function_fn_variadic_print_format_setting_errno : sig
end

module Function_fn_with_array_arg : sig
end

module Function_fn_with_array_arg_setting_errno : sig
end

module Function_fn_with_bool_array_and_string_arg : sig
end

module Function_fn_with_enum_flag : sig
  module F : sig
    include module type of Flag
  end
end

module Function_fn_with_enum_flag_setting_errno : sig
  module F : sig
    include module type of Flag
  end
end

module Function_fn_with_fn_pointer_arg : sig
  module Fn : sig
    include module type of Function_pointer_641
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



val fn_expecting_nonnull_string : string -> int 
  (**  [fn_expecting_nonnull_string p]*)

val fn_lwt_job : unit -> (int) Lwt.t 
  (**  [fn_lwt_job ()]*)

val fn_lwt_job_setting_errno : unit -> (int * int) Lwt.t 
  (**  [fn_lwt_job_setting_errno ()]*)

val fn_lwt_job_variadic_print_format : ('a, Format.formatter, unit,int Lwt.t) format4-> 'a 
  (**  [fn_lwt_job_variadic_print_format fmt vararg]*)

val fn_lwt_job_variadic_print_format_setting_errno : ('a, Format.formatter, unit,(int * int) Lwt.t) format4-> 'a 
  (**  [fn_lwt_job_variadic_print_format_setting_errno fmt vararg]*)

val fn_lwt_jobs_returning_enum_flag : Flag.t list -> (Flag.t list) Lwt.t 
  (**  [fn_lwt_jobs_returning_enum_flag f]*)

val fn_lwt_jobs_returning_enum_flag_setting_errno : Flag.t list -> (Flag.t list * int) Lwt.t 
  (**  [fn_lwt_jobs_returning_enum_flag_setting_errno f]*)

val fn_lwt_preemptive : unit -> (int) Lwt.t 
  (**  [fn_lwt_preemptive ()]*)

val fn_lwt_preemptive_setting_errno : unit -> (int * int) Lwt.t 
  (**  [fn_lwt_preemptive_setting_errno ()]*)

val fn_lwt_preemptive_variadic_print_format : ('a, Format.formatter, unit,int Lwt.t) format4-> 'a 
  (**  [fn_lwt_preemptive_variadic_print_format fmt vararg]*)

val fn_lwt_preemptive_variadic_print_format_setting_errno : ('a, Format.formatter, unit,(int * int) Lwt.t) format4-> 'a 
  (**  [fn_lwt_preemptive_variadic_print_format_setting_errno fmt vararg]*)

val fn_returning_enum_flag : Flag.t list -> Flag.t list 
  (**  [fn_returning_enum_flag f]*)

val fn_setting_errno : unit -> (unit * int) 
  (**  [fn_setting_errno ()]*)

val fn_variadic_print_format : ('a, Format.formatter, unit,int) format4-> 'a 
  (**  [fn_variadic_print_format fmt vararg]*)

val fn_variadic_print_format_setting_errno : ('a, Format.formatter, unit,(int * int)) format4-> 'a 
  (**  [fn_variadic_print_format_setting_errno fmt vararg]*)

val fn_with_array_arg : ((int) list) -> int 
  (**  [fn_with_array_arg p count]*)

val fn_with_array_arg_setting_errno : ((int) list) -> (int * int) 
  (**  [fn_with_array_arg_setting_errno p count]*)

val fn_with_bool_array_and_string_arg : ((bool) list) -> string option -> bool 
  (**  [fn_with_bool_array_and_string_arg p count str]*)

val fn_with_enum_flag : Flag.t list -> int 
  (**  [fn_with_enum_flag f]*)

val fn_with_enum_flag_setting_errno : Flag.t list -> (int * int) 
  (**  [fn_with_enum_flag_setting_errno f]*)

val fn_with_fn_pointer_arg : Function_pointer_641.t -> int 
  (**  [fn_with_fn_pointer_arg fn]*)

val fn_with_named_arg : int -> int 
  (**  [fn_with_named_arg i]*)

val fn_with_pointer_arg : int ptr -> int 
  (**  [fn_with_pointer_arg i]*)

val fn_with_qualified_arg : int -> int 
  (**  [fn_with_qualified_arg i]*)

val fn_with_string : string option -> int 
  (**  [fn_with_string some_str]*)

val fn_with_unnamed_arg : int -> int 
  (**  [fn_with_unnamed_arg param_0]*)

val simple_fn : unit -> int 
  (**  [simple_fn ()]*)

val simple_fn_no_explicit_void : unit -> int 
  (**  [simple_fn_no_explicit_void ()]*)

(** {2 Constants} *)

include module type of Bindomando_C.Constants (** @inline *)

val e1 : int64
  (** Enumeration value [e1] *)

val e2 : int64
  (** Enumeration value [e2] *)