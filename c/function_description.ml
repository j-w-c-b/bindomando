open Ctypes
open Treesitter_sys

module Functions (F : Ctypes.FOREIGN) = struct
  open F

  let tree_sitter_c =
    foreign "tree_sitter_c" (void @-> returning (ptr (const Ts_language.t)))
end
