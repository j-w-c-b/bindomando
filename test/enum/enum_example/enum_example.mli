[@@@warning "-33"]

(** {1 enum_example} *)

(**/**)
module Bindomando_C = Bindomando_C
(**/**)


open Ctypes
open Bindomando_C.Types

(** {2 Types} *)



  (** OCaml Bindings for Type [__bindomando_enum_1]
  *)
  module M___bindomando_enum_1 : sig
    include module type of M___bindomando_enum_1.Variants (** @inline *)

    val t : t typ (** Value representing the  type *)
  end

  (** OCaml Bindings for Enum [tagged]
  *)
  module Enum_tagged : sig
    include module type of Enum_tagged.Variants (** @inline *)

    val t : t typ (** Value representing the  type *)
  end

  (** OCaml Bindings for Enum [typedef_tag]
  *)
  module Enum_typedef_tag : sig
    include module type of Enum_typedef_tag.Variants (** @inline *)

    val t : t typ (** Value representing the  type *)
  end

  (** OCaml Bindings for Enum [flag_enum]
  *)
  module Enum_flag_enum : sig

    include module type of Enum_flag_enum (** @inline *)

    module Variants : module type of Enum_flag_enum.Variants

    include Bindomando_types.Flag_enum.FLAG_ENUM
      with type t = t
      and type u = int
  end

  (** OCaml Bindings for Enum [flag_with_underlying_type]
  *)
  module Enum_flag_with_underlying_type : sig

    include module type of Enum_flag_with_underlying_type (** @inline *)

    module Variants : module type of Enum_flag_with_underlying_type.Variants

    include Bindomando_types.Flag_enum.FLAG_ENUM
      with type t = t
      and type u = Signed.long
  end

  (** OCaml Bindings for Type [tanon]
  *)
  module Tanon : sig
    include module type of Tanon.Variants (** @inline *)

    val t : t typ (** Value representing the  type *)
  end

  (** OCaml Bindings for Type [typedefed_enum]
  *)
  module Typedefed_enum : sig
    include module type of Typedefed_enum (** @inline *)
  end

(* Function parameter types *)

(** {2 Functions} *)



(** {2 Constants} *)

include module type of Bindomando_C.Constants (** @inline *)

val anon1 : int64
  (** Enumeration value [anon1] *)

val anon2 : int64
  (** Enumeration value [anon2] *)

val anon3 : int64
  (** Enumeration value [anon3] *)

val tagged1 : int64
  (** Enumeration value [tagged1] *)

val tagged2 : int64
  (** Enumeration value [tagged2] *)

val tagged3 : int64
  (** Enumeration value [tagged3] *)

val ttagged1 : int64
  (** Enumeration value [ttagged1] *)

val flag_1 : int64
  (** Enumeration value [flag_1] *)

val flag_2 : int64
  (** Enumeration value [flag_2] *)

val flag_3 : int64
  (** Enumeration value [flag_3] *)

val underlying_flag_1 : int64
  (** Enumeration value [underlying_flag_1] *)

val underlying_flag_2 : int64
  (** Enumeration value [underlying_flag_2] *)

val underlying_flag_3 : int64
  (** Enumeration value [underlying_flag_3] *)

val tanon1 : int64
  (** Enumeration value [tanon1] *)

val tanon2 : int64
  (** Enumeration value [tanon2] *)

val tanon3 : int64
  (** Enumeration value [tanon3] *)

val tanon4 : int64
  (** Enumeration value [tanon4] *)