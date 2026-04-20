[@@@warning "-33"]

open Ctypes
open Types_generated

module Functions (F : Ctypes.FOREIGN) = struct
  open F

  let tree_sitter_language_version : int ptr result =
    foreign_value "__bindomando_tree_sitter_language_version" (const int)

  let tree_sitter_min_compatible_language_version : int ptr result =
    foreign_value "__bindomando_tree_sitter_min_compatible_language_version"
      (const int)
end
