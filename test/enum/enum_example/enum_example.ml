 [@@@warning "-33"]
open Ctypes

(**/**)
module Bindomando_C = Bindomando_C
(**/**)

open (struct module F = Ctypes end)

open Bindomando_C.Types



  (** OCaml Bindings for Type [__bindomando_enum_1]
  *)
  module M___bindomando_enum_1 = struct
    include M___bindomando_enum_1
  end

  (** OCaml Bindings for Enum [tagged]
  *)
  module Enum_tagged = struct
    include Enum_tagged
  end

  (** OCaml Bindings for Enum [typedef_tag]
  *)
  module Enum_typedef_tag = struct
    include Enum_typedef_tag
  end

  (** OCaml Bindings for Type [tanon]
  *)
  module Tanon = struct
    include Tanon
  end

  (** OCaml Bindings for Type [typedefed_enum]
  *)
  module Typedefed_enum = struct
    include Typedefed_enum (** @inline *)
  end
open Bindomando_C.Functions_sequential_ignore_errno
include Bindomando_C.Constants

  let anon1 = Bindomando_C.Types.M___bindomando_enum_1.Enumerations.anon1
  (** Enumeration value [anon1] *)

  let anon2 = Bindomando_C.Types.M___bindomando_enum_1.Enumerations.anon2
  (** Enumeration value [anon2] *)

  let anon3 = Bindomando_C.Types.M___bindomando_enum_1.Enumerations.anon3
  (** Enumeration value [anon3] *)

  let tagged1 = Bindomando_C.Types.Enum_tagged.Enumerations.tagged1
  (** Enumeration value [tagged1] *)

  let tagged2 = Bindomando_C.Types.Enum_tagged.Enumerations.tagged2
  (** Enumeration value [tagged2] *)

  let tagged3 = Bindomando_C.Types.Enum_tagged.Enumerations.tagged3
  (** Enumeration value [tagged3] *)

  let ttagged1 = Bindomando_C.Types.Enum_typedef_tag.Enumerations.ttagged1
  (** Enumeration value [ttagged1] *)

  let tanon1 = Bindomando_C.Types.Tanon.Enumerations.tanon1
  (** Enumeration value [tanon1] *)

  let tanon2 = Bindomando_C.Types.Tanon.Enumerations.tanon2
  (** Enumeration value [tanon2] *)

  let tanon3 = Bindomando_C.Types.Tanon.Enumerations.tanon3
  (** Enumeration value [tanon3] *)

  let tanon4 = Bindomando_C.Types.Tanon.Enumerations.tanon4
  (** Enumeration value [tanon4] *)