open Types

val symbol_count : language -> int
val symbol_for_name : language -> string -> bool -> symbol
val field_count : language -> int
val field_name_for_id : language -> field_id -> string
val field_id_for_name : language -> string -> field_id
val symbol_name : language -> symbol -> string
val symbol_type : language -> symbol -> symbol_type
