 [@@@warning "-33"]
open Ctypes

(**/**)
module Bindomando_C = Bindomando_C
(**/**)

open (struct module F = Ctypes end)

open Bindomando_C.Types



  (** OCaml Bindings for Type [b]
  Typedef to bool
  *)
  module B = struct
    include B (** @inline *)
  end

  (** OCaml Bindings for Type [c]
  Typedef to char
  *)
  module C = struct
    include C (** @inline *)
  end

  (** OCaml Bindings for Type [uc]
  Typedef to unsigned char
  *)
  module Uc = struct
    include Uc (** @inline *)
  end

  (** OCaml Bindings for Type [i]
  Typedef to int
  *)
  module I = struct
    include I (** @inline *)
  end

  (** OCaml Bindings for Type [ui]
  Typedef to unsigned int
  *)
  module Ui = struct
    include Ui (** @inline *)
  end

  (** OCaml Bindings for Type [l]
  Typedef to long
  *)
  module L = struct
    include L (** @inline *)
  end

  (** OCaml Bindings for Type [ul]
  Typedef to unsigned long
  *)
  module Ul = struct
    include Ul (** @inline *)
  end

  (** OCaml Bindings for Type [ll]
  Typedef to long long
  *)
  module Ll = struct
    include Ll (** @inline *)
  end

  (** OCaml Bindings for Type [ull]
  Typedef to unsigned long long
  *)
  module Ull = struct
    include Ull (** @inline *)
  end

  (** OCaml Bindings for Type [fl]
  Typedef to float
  *)
  module Fl = struct
    include Fl (** @inline *)
  end

  (** OCaml Bindings for Type [d]
  Typedef to double
  *)
  module D = struct
    include D (** @inline *)
  end
open Bindomando_C.Functions_sequential_ignore_errno
include Bindomando_C.Constants

  let scalar_b = !@ scalar_b
  (** Boolean constant [true]
  *)

  let scalar_c = !@ scalar_c
  (** Char constant 'c'
  *)

  let scalar_i = !@ scalar_i
  (** Integer constant -33
  *)

  let scalar_uc = !@ scalar_uc
  (** Unsigned char constant ')'
  *)