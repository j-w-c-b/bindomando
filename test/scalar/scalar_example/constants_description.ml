[@@@warning "-33"]

open Ctypes
open Types_generated

module Functions (F : Ctypes.FOREIGN) = struct
  open F

  let scalar_b : bool ptr result =
    foreign_value "__bindomando_scalar_b" (const bool)

  let scalar_c : char ptr result =
    foreign_value "__bindomando_scalar_c" (const char)

  let scalar_i : int ptr result =
    foreign_value "__bindomando_scalar_i" (const int)

  let scalar_uc : Unsigned.uchar ptr result =
    foreign_value "__bindomando_scalar_uc" (const uchar)
end
