open Ctypes_std_views
open Treesitter_sys

let symbol_count self = ts_language_symbol_count self |> Unsigned.UInt32.to_int

let symbol_for_name self name is_named =
  ts_language_symbol_for_name self (char_ptr_of_string name)
    (String.length name |> Unsigned.UInt32.of_int)
    is_named

let field_count self = ts_language_field_count self |> Unsigned.UInt32.to_int

let field_name_for_id self field_id =
  ts_language_field_name_for_id self field_id |> string_of_char_ptr

let field_id_for_name self name =
  ts_language_field_id_for_name self (char_ptr_of_string name)
    (String.length name |> Unsigned.UInt32.of_int)

let symbol_name self symbol =
  ts_language_symbol_name self symbol |> string_of_char_ptr

let symbol_type self symbol = ts_language_symbol_type self symbol
