[@@@warning "-33"]

(** {1 scalar_example} *)

(**/**)
module Bindomando_C = Bindomando_C
(**/**)


open Ctypes
open Bindomando_C.Types

(** {2 Types} *)



  (** OCaml Bindings for Type [b]
  Typedef to bool
  *)
  module B : sig
    include module type of B (** @inline *)
  end

  (** OCaml Bindings for Type [c]
  Typedef to char
  *)
  module C : sig
    include module type of C (** @inline *)
  end

  (** OCaml Bindings for Type [uc]
  Typedef to unsigned char
  *)
  module Uc : sig
    include module type of Uc (** @inline *)
  end

  (** OCaml Bindings for Type [i]
  Typedef to int
  *)
  module I : sig
    include module type of I (** @inline *)
  end

  (** OCaml Bindings for Type [ui]
  Typedef to unsigned int
  *)
  module Ui : sig
    include module type of Ui (** @inline *)
  end

  (** OCaml Bindings for Type [l]
  Typedef to long
  *)
  module L : sig
    include module type of L (** @inline *)
  end

  (** OCaml Bindings for Type [ul]
  Typedef to unsigned long
  *)
  module Ul : sig
    include module type of Ul (** @inline *)
  end

  (** OCaml Bindings for Type [ll]
  Typedef to long long
  *)
  module Ll : sig
    include module type of Ll (** @inline *)
  end

  (** OCaml Bindings for Type [ull]
  Typedef to unsigned long long
  *)
  module Ull : sig
    include module type of Ull (** @inline *)
  end

  (** OCaml Bindings for Type [fl]
  Typedef to float
  *)
  module Fl : sig
    include module type of Fl (** @inline *)
  end

  (** OCaml Bindings for Type [d]
  Typedef to double
  *)
  module D : sig
    include module type of D (** @inline *)
  end

(* Function parameter types *)

(** {2 Functions} *)



(** {2 Constants} *)

include module type of Bindomando_C.Constants (** @inline *)

val scalar_b : bool
(** Boolean constant [true]
  *)

val scalar_c : char
(** Char constant 'c'
  *)

val scalar_i : int
(** Integer constant -33
  *)

val scalar_uc : Unsigned.uchar
(** Unsigned char constant ')'
  *)