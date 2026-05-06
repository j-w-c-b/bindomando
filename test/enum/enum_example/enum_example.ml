 [@@@warning "-33"]
open Ctypes

module Bindomando_C = Bindomando_C

open (struct module F = Ctypes end)

open Bindomando_C.Types


  module M___bindomando_enum_1 = struct
    include M___bindomando_enum_1
  end
  module Enum_tagged = struct
    include Enum_tagged
  end
  module Enum_typedef_tag = struct
    include Enum_typedef_tag
  end
  module Enum_flag_enum : sig
    include module type of Enum_flag_enum

    include Bindomando_types.Flag_enum.FLAG_ENUM
      with type t = t
      and type u = int
  end =
    (struct

      include Enum_flag_enum

      module S = struct
        include Enum_flag_enum
        open Enum_flag_enum.Enumerations
        module Underlying_type = Int
        let values =
        [
          (Flag_1, Int64.to_int  flag_1);
          (Flag_2, Int64.to_int  flag_2);
          (Flag_3, Int64.to_int  flag_3);
        ]
      end

      include Bindomando_types.Flag_enum.Make (S)

  end)
  module Enum_flag_with_underlying_type : sig
    include module type of Enum_flag_with_underlying_type

    include Bindomando_types.Flag_enum.FLAG_ENUM
      with type t = t
      and type u = Signed.long
  end =
    (struct

      include Enum_flag_with_underlying_type

      module S = struct
        include Enum_flag_with_underlying_type
        open Enum_flag_with_underlying_type.Enumerations
        module Underlying_type = Signed.Long
        let values =
        [
          (Underlying_flag_1, Signed.Long.of_int64  underlying_flag_1);
          (Underlying_flag_2, Signed.Long.of_int64  underlying_flag_2);
          (Underlying_flag_3, Signed.Long.of_int64  underlying_flag_3);
        ]
      end

      include Bindomando_types.Flag_enum.Make (S)

  end)
  module Tanon = struct
    include Tanon
  end

  module Typedefed_enum = struct
    include Typedefed_enum

  end

(* Function parameter types *)
open Bindomando_C.Functions_sequential_ignore_errno

(* Functions *)

(* Constants *)
include Bindomando_C.Constants

let anon1 = Bindomando_C.Types.M___bindomando_enum_1.Enumerations.anon1

let anon2 = Bindomando_C.Types.M___bindomando_enum_1.Enumerations.anon2

let anon3 = Bindomando_C.Types.M___bindomando_enum_1.Enumerations.anon3

let tagged1 = Bindomando_C.Types.Enum_tagged.Enumerations.tagged1

let tagged2 = Bindomando_C.Types.Enum_tagged.Enumerations.tagged2

let tagged3 = Bindomando_C.Types.Enum_tagged.Enumerations.tagged3

let ttagged1 = Bindomando_C.Types.Enum_typedef_tag.Enumerations.ttagged1

let flag_1 = Bindomando_C.Types.Enum_flag_enum.Enumerations.flag_1

let flag_2 = Bindomando_C.Types.Enum_flag_enum.Enumerations.flag_2

let flag_3 = Bindomando_C.Types.Enum_flag_enum.Enumerations.flag_3

let underlying_flag_1 = Bindomando_C.Types.Enum_flag_with_underlying_type.Enumerations.underlying_flag_1

let underlying_flag_2 = Bindomando_C.Types.Enum_flag_with_underlying_type.Enumerations.underlying_flag_2

let underlying_flag_3 = Bindomando_C.Types.Enum_flag_with_underlying_type.Enumerations.underlying_flag_3

let tanon1 = Bindomando_C.Types.Tanon.Enumerations.tanon1

let tanon2 = Bindomando_C.Types.Tanon.Enumerations.tanon2

let tanon3 = Bindomando_C.Types.Tanon.Enumerations.tanon3

let tanon4 = Bindomando_C.Types.Tanon.Enumerations.tanon4