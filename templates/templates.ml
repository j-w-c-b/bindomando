open Jingoo.Jg_types
open Models
module Jingoo_utils = Jingoo_utils

let rec pointee_type types t =
  let open Type in
  match t with
  | Pointer { type_id; _ } -> Type.Map.find type_id types
  | Typedef { type_id; _ } -> pointee_type types (Type.Map.find type_id types)
  | _ -> Format.kasprintf failwith "Not a pointer type: %a" Type.pp t

let find_input_array_parameters parameters =
  snd
    (List.fold_left
       (fun (index, acc) (parameter : Type.function_parameter) ->
         match
           List.find_map
             (function
               | Attribute.Access
                   { access_mode; size_index = Some size_index; _ }
                 when access_mode = Read_only || access_mode = Read_write ->
                   Some size_index
               | _ -> None)
             parameter.attributes
         with
         | Some access_attr ->
             (index + 1, (index, access_attr, parameter) :: acc)
         | None -> (index + 1, acc))
       (1, []) parameters)

let typedef_for_type id types =
  match
    List.find_opt
      (fun (_k, value) ->
        match value with
        | Type.Typedef t when t.type_id = id -> true
        | _ -> false)
      (Type.Map.bindings types)
  with
  | Some (_, Typedef t) -> Some t
  | _ -> None

module Int_set = Set.Make (Int)

let rec is_pointer id types =
  let open Type in
  match Type.Map.find id types with
  | Pointer _ | Function_pointer _ -> true
  | Typedef { type_id; _ } -> is_pointer type_id types
  | _ -> false

let keywords =
  [|
    "and";
    "as";
    "assert";
    "asr";
    "begin";
    "class";
    "constraint";
    "do";
    "done";
    "downto";
    "effect";
    "else";
    "end";
    "exception";
    "external";
    "false";
    "for";
    "fun";
    "function";
    "functor";
    "if";
    "in";
    "include";
    "inherit";
    "initializer";
    "land";
    "lazy";
    "let";
    "lor";
    "lsl";
    "lsr";
    "lxor";
    "match";
    "method";
    "mod";
    "module";
    "mutable";
    "new";
    "nonrec";
    "object";
    "of";
    "open";
    "or";
    "private";
    "rec";
    "sig";
    "struct";
    "then";
    "to";
    "true";
    "try";
    "type";
    "val";
    "virtual";
    "when";
    "while";
    "with";
  |]

let is_posix_extension identifier =
  Array.mem identifier
    [|
      "blkcnt_t";
      "blksize_t";
      "clock_t";
      "clockid_t";
      "dev_t";
      "fsblkcnt_t";
      "fsfilcnt_t";
      "gid_t";
      "id_t";
      "ino_t";
      "key_t";
      "mode_t";
      "nlink_t";
      "off_t";
      "pid_t";
      "ssize_t";
      "time_t";
      "uid_t";
      "useconds_t";
      "suseconds_t";
      "pthread_attr_t";
      "pthread_cond_t";
      "pthread_condattr_t";
      "pthread_key_t";
      "pthread_mutex_t";
      "pthread_mutexattr_t";
      "pthread_once_t";
      "pthread_rwlock_t";
      "pthread_rwlockattr_t";
      "pthread_t";
    |]

let is_posix_time2_extension identifier =
  Array.mem identifier [| "tm"; "timespec"; "timeval"; "itimerval" |]

let numeric = Str.regexp "^[0-9]"
let non_alpha = Str.regexp "^[_0-9]"

let c_to_ocaml identifier =
  let s =
    identifier
    |> Camelsnakekebab.split_words
    |> List.map String.lowercase_ascii
    |> String.concat "_"
  in
  if Array.mem s keywords then s ^ "_"
  else if Str.string_match numeric s 0 then "_" ^ s
  else s

let c_to_ocaml_module identifier =
  let s =
    identifier
    |> Camelsnakekebab.split_words
    |> List.mapi (fun i s ->
        if i = 0 then String.lowercase_ascii s |> String.capitalize_ascii
        else String.lowercase_ascii s)
    |> String.concat "_"
  in
  if Str.string_match non_alpha s 0 then "M_" ^ s else s

let c_to_ocaml_variant identifier =
  let s =
    identifier
    |> Camelsnakekebab.split_words
    |> List.mapi (fun i s ->
        if i = 0 then String.lowercase_ascii s |> String.capitalize_ascii
        else String.lowercase_ascii s)
    |> String.concat "_"
  in
  if Str.string_match non_alpha s 0 then "V_" ^ s else s

let odoc_docs _types declarations docs =
  let open Declaration in
  let since_re = Str.regexp "[\\@]since"
  and link_re =
    Str.regexp
      "\\(\\[\\([^]]*\\)\\](\\([^)]*\\))\\)\\|\\(\\(^\\|[ \t\r\n\
       ]\\)\\(https?://[^ \t\r\n\
       ]*\\)\\)"
  and param_re =
    Str.regexp
      "[\\@]param\\(\\[\\(in\\|out\\)\\]\\)?[ \t\r\n\
       ][ \t\r\n\
       ]*\\([^ \t\r\n\
       ]*\\)"
  and return_re =
    Str.regexp
      "[\\@]\\(retval\\|returns\\|returns\\)[ \t\r\n\
       ][ \t\r\n\
       ]*\\([^ \t\r\n\
       ]*\\)"
  and sa_re = Str.regexp "[\\@]\\(sa\\|see\\)[^a-zA-z]*\\([^ \t\r\n]*\\)"
  and reference = Str.regexp "\\(^\\|[ \t\r\n]\\)#\\([a-zA-Z0-9_]*\\)"
  and fncall = Str.regexp "\\(^\\|[ \t\r\n]\\)\\([a-zA-Z0-9_]*\\)()"
  and ocaml_comment_start_re = Str.regexp {|(\*|}
  and ocaml_comment_end_re = Str.regexp {|\*)|}
  and code_span = Str.regexp {|`\([^`][^`]*\)`|}
  and code_block_re = Str.regexp "```\\(.*\\)\\([^`]*\\)```"
  and code_block_placeholder_re =
    Str.regexp {|BINDOMANDO_CODE_BLOCK_\([0-9]*\)|}
  in
  let module String_hash = Hashtbl.Make (String) in
  let code_blocks = String_hash.create 16 in
  let code_block_count = ref 0 in
  docs
  |> Str.global_replace ocaml_comment_start_re "( *"
  |> Str.global_replace ocaml_comment_end_re "* )"
  |> Str.global_substitute code_block_re (fun m ->
      let key = "BINDOMANDO_CODE_BLOCK_" ^ string_of_int !code_block_count in
      incr code_block_count;
      begin match Str.matched_group 1 m with
      | "" ->
          String_hash.add code_blocks key ("{v" ^ Str.matched_group 2 m ^ "v}")
      | lang ->
          String_hash.add code_blocks key
            ("{@" ^ lang ^ "[" ^ Str.matched_group 2 m ^ "]}")
      end;
      key)
  |> Str.global_replace since_re "@since"
  |> Str.global_substitute param_re (fun m ->
      match Str.matched_group 2 m with
      | direction ->
          "@param " ^ Str.matched_group 3 m ^ " {i " ^ direction ^ "}"
      | exception Not_found -> "@param " ^ Str.matched_group 3 m)
  |> Str.global_replace return_re {|@return \2|}
  |> Str.global_substitute link_re (fun m ->
      match Str.matched_group 1 m with
      | _ ->
          let text = Str.matched_group 2 m and link = Str.matched_group 3 m in
          Format.sprintf "{{:%s}%s}" link text
      | exception Not_found ->
          let link = Str.matched_group 4 m in
          let uri = Uri.of_string link in
          Format.sprintf "{{:%s}%s}" link
            (Option.fold ~none:"" ~some:Fun.id (Uri.host uri)))
  |> Str.global_substitute reference (fun m ->
      let open Declaration in
      let symname = Str.matched_group 2 m in
      let before = try Str.matched_group 1 m with Not_found -> "" in

      begin match Declaration.Map.find symname declarations with
      | Function { name; _ } -> before ^ "{!" ^ c_to_ocaml name ^ "}"
      | Macro { name; _ } -> before ^ "{!Constants." ^ c_to_ocaml name ^ "}"
      | Typedef { name; _ } ->
          before ^ "{!" ^ c_to_ocaml_module name ^ ".type-t}"
      | Enum { tag; _ } | Struct { tag; _ } | Union { tag; _ } ->
          before ^ "{!" ^ c_to_ocaml tag ^ "}"
      | _ | (exception Not_found) -> m
      end)
  |> Str.global_substitute fncall (fun m ->
      let open Declaration in
      let symname = Str.matched_group 2 m in
      let before = try Str.matched_group 1 m with Not_found -> "" in

      begin match Declaration.Map.find symname declarations with
      | Function { name; _ } | Macro { name; _ } | Variable { name; _ } ->
          before ^ "{!" ^ c_to_ocaml name ^ "}()"
      | _ | (exception Not_found) -> m
      end)
  |> Str.global_replace code_span {|[\1]|}
  |> Str.global_substitute sa_re (fun m ->
      let symbol_name = Str.matched_group 2 m in
      match Map.find symbol_name declarations with
      | Function { name; _ } -> "{b See also} {!" ^ c_to_ocaml name ^ "}"
      | Typedef { name; _ } ->
          "{b See also} {!" ^ c_to_ocaml_module name ^ ".type-t}"
      | Variable { name; _ } -> "{b See also} {!" ^ c_to_ocaml name ^ "}"
      | Macro { name; _ } -> "{b See also} {!Constants." ^ c_to_ocaml name ^ "}"
      | Struct { tag; _ } | Union { tag; _ } | Enum { tag; _ } ->
          "{b See also} {!" ^ c_to_ocaml_module tag ^ ".type-t}"
      | exception Not_found -> "{b See also} " ^ symbol_name)
  |> Str.global_substitute code_block_re (fun m ->
      let key = "BINDOMANDO_CODE_BLOCK_" ^ string_of_int !code_block_count in
      incr code_block_count;
      begin match Str.matched_group 1 m with
      | "" ->
          String_hash.add code_blocks key ("{v" ^ Str.matched_group 2 m ^ "v}")
      | lang ->
          String_hash.add code_blocks key
            ("{@" ^ lang ^ "[" ^ Str.matched_group 2 m ^ "]}")
      end;
      key)
  |> Str.global_substitute code_block_placeholder_re (fun m ->
      let key = "BINDOMANDO_CODE_BLOCK_" ^ Str.matched_group 1 m in
      String_hash.find code_blocks key)

let get_filename t =
  let open Declaration in
  match t with
  | Function { filename; _ }
  | Typedef { filename; _ }
  | Enum { filename; _ }
  | Struct { filename; _ }
  | Union { filename; _ }
  | Variable { filename; _ }
  | Macro { filename; _ } ->
      filename

let get_type_filename t =
  let open Type in
  match t with
  | Array { filename; _ }
  | Enum { filename; _ }
  | Function_block { filename; _ }
  | Function_pointer { filename; _ }
  | Function_type { filename; _ }
  | Pointer { filename; _ }
  | Struct { filename; _ }
  | Type_identifier { filename; _ }
  | Typedef { filename; _ }
  | Union { filename; _ } ->
      filename

let get_name t =
  let open Declaration in
  match t with
  | Function { name; _ }
  | Typedef { name; _ }
  | Variable { name; _ }
  | Macro { name; _ } ->
      name
  | Enum { tag = t; _ } -> c_to_ocaml ("enum_" ^ t)
  | Struct { tag = t; _ } -> c_to_ocaml ("struct_" ^ t)
  | Union { tag = t; _ } -> c_to_ocaml ("union_" ^ t)

let get_type_name t =
  let open Type in
  match t with
  | Typedef { name; _ } | Type_identifier { name; _ } -> Some name
  | Enum { tag = t; _ } -> Option.map (fun s -> c_to_ocaml ("enum_" ^ s)) t
  | Struct { tag = t; _ } -> Option.map (fun s -> c_to_ocaml ("struct_" ^ s)) t
  | Union { tag = t; _ } -> Option.map (fun s -> c_to_ocaml ("union_" ^ s)) t
  | _ -> None

let rec get_agg_id t types =
  let open Type in
  match t with
  | Enum { agg_id = Some agg_id; _ } | Function_type { agg_id = Some agg_id; _ }
    ->
      begin match Type.Map.find agg_id types with
      | (Type.Struct t | Union t) when Option.is_some t.tag -> Some agg_id
      | Struct _ | Union _ ->
          begin match typedef_for_type agg_id types with
          | Some { id; _ } -> Some id
          | None -> Some agg_id
          end
      | _ -> None
      end
  | Function_pointer { type_id; _ } ->
      get_agg_id (Type.Map.find type_id types) types
  | _ -> None

let skip_header filename (config : Config.t) =
  if filename = "<stdin>" then false
  else
    Option.is_none
      (List.find_opt
         (fun re ->
           try Str.search_forward re filename 0 <> -1 with Not_found -> false)
         config.match_headers)

let skip_declaration t (config : Config.t) =
  let filename = get_filename t and name = get_name t in
  skip_header filename config
  || Option.is_some
       (List.find_opt
          (fun re ->
            try Str.search_forward re name 0 <> -1 with Not_found -> false)
          config.skip_declarations)

let skip_type (t : Type.t) (config : Config.t) =
  let filename = get_type_filename t and name = get_type_name t in
  skip_header filename config
  ||
  match name with
  | Some name ->
      Option.is_some
        (List.find_opt
           (fun re ->
             try Str.search_forward re name 0 <> -1 with Not_found -> false)
           config.skip_types)
  | _ -> false

(* only for use with enum underlying types *)
let identifier_ocaml_underlying_type_module t =
  let open Type in
  let name =
    match t with
    | Typedef { name; _ } -> name
    | Type_identifier { name; _ } -> name
    | err -> Format.kasprintf failwith "Invalid type identifier %a" pp err
  in
  match
    String.concat " " (List.sort String.compare (String.split_on_char ' ' name))
  with
  | "char signed" -> "Int"
  | "char unsigned" -> "Unsigned.UChar"
  | "short" | "int short" | "short signed" | "int short signed" -> "Int"
  | "short unsigned" | "int short unsigned" -> "Unsigned.UShort"
  | "int" | "int signed" | "signed" -> "Int"
  | "int unsigned" | "unsigned" -> "Unsigned.UInt"
  | "long" | "int long" | "long signed" | "int long signed" -> "Signed.Long"
  | "long unsigned" | "int long unsigned" -> "Unsigned.ULong"
  | "long long" | "int long long" | "long long signed" | "int long long signed"
    ->
      "Signed.LLong"
  | "long long unsigned" | "int long long unsigned" -> "Unsigned.ULLong"
  | "size_t" -> "Unsigned.size_t"
  | "int8_t" -> "Int"
  | "int16_t" -> "Int"
  | "int32_t" -> "Int32"
  | "int64_t" -> "Int64"
  | "uint8_t" -> "Unsigned.UInt8"
  | "uint16_t" -> "Unsigned.UInt16"
  | "uint32_t" -> "Unsigned.UInt32"
  | "uint64_t" -> "Unsigned.UInt64"
  | err -> Format.kasprintf failwith "Invalid enum underlying type %s" err

let identifier_ocaml_type name =
  match
    String.concat " " (List.sort String.compare (String.split_on_char ' ' name))
  with
  | "void" -> "unit"
  | "_Bool" | "bool" -> "bool"
  | "char" -> "char"
  | "char signed" -> "int"
  | "char unsigned" -> "Unsigned.uchar"
  | "short" | "int short" | "short signed" | "int short signed" -> "int"
  | "short unsigned" | "int short unsigned" -> "Unsigned.ushort"
  | "int" | "int signed" | "signed" -> "int"
  | "int unsigned" | "unsigned" -> "Unsigned.uint"
  | "long" | "int long" | "long signed" | "int long signed" -> "Signed.long"
  | "long unsigned" | "int long unsigned" -> "Unsigned.ulong"
  | "long long" | "int long long" | "long long signed" | "int long long signed"
    ->
      "Signed.llong"
  | "long long unsigned" | "int long long unsigned" -> "Unsigned.ullong"
  | "float" -> "float"
  | "double" -> "float"
  | "double long" -> "LDouble.t"
  | "size_t" -> "Unsigned.size_t"
  | "int8_t" -> "int"
  | "int16_t" -> "int"
  | "int32_t" -> "int32"
  | "int64_t" -> "int64"
  | "uint8_t" -> "Unsigned.uint8"
  | "uint16_t" -> "Unsigned.uint16"
  | "uint32_t" -> "Unsigned.uint32"
  | "uint64_t" -> "Unsigned.uint64"
  | "intptr_t" -> "Intptr.t"
  | "uintptr_t" -> "Uintptr.t"
  | "ptrdiff_t" -> "Ptrdiff.t"
  | _ -> name

let identifier_ocaml_type_value name =
  match
    String.concat " " (List.sort String.compare (String.split_on_char ' ' name))
  with
  | "void" -> "void"
  | "_Bool" | "bool" -> "bool"
  | "char" -> "char"
  | "char signed" -> "schar"
  | "char unsigned" -> "uchar"
  | "short" | "int short" | "short signed" | "int short signed" -> "short"
  | "short unsigned" | "int short unsigned" -> "ushort"
  | "int" | "int signed" -> "int"
  | "int unsigned" | "unsigned" -> "uint"
  | "long" | "int long" | "long signed" | "int long signed" -> "long"
  | "long unsigned" | "int long unsigned" -> "ulong"
  | "long long" | "int long long" | "long long signed" | "int long long signed"
    ->
      "llong"
  | "long long unsigned" | "int long long unsigned" -> "ullong"
  | "float" -> "float"
  | "double" -> "double"
  | "double long" -> "ldouble"
  | "size_t" -> "size_t"
  | "ptrdiff_t" -> "ptrdiff_t"
  | _ -> name

let rec is_flag_enum t types =
  let open Attribute in
  match t with
  | Type.Enum enum ->
      Option.is_some
        (List.find_opt
           (function Flag_enum -> true | _ -> false)
           enum.attributes)
  | Type.Typedef { type_id; _ } ->
      let ty = Type.Map.find type_id types in
      is_flag_enum ty types
  | _ -> false

let type_is_base_type identifier =
  match
    String.concat " "
      (List.sort String.compare (String.split_on_char ' ' identifier))
  with
  | "void" | "_Bool" | "bool" | "char" | "char signed" | "char unsigned"
  | "short" | "int short" | "short signed" | "int short signed"
  | "short unsigned" | "int short unsigned" | "int" | "int signed"
  | "int unsigned" | "unsigned" | "long" | "int long" | "long signed"
  | "int long signed" | "long unsigned" | "int long unsigned" | "long long"
  | "int long long" | "long long signed" | "int long long signed"
  | "long long unsigned" | "int long long unsigned" | "float" | "double"
  | "double long" | "size_t" | "int8_t" | "int16_t" | "int32_t" | "int64_t"
  | "uint8_t" | "uint16_t" | "uint32_t" | "uint64_t" | "intptr_t" | "uintptr_t"
  | "ptrdiff_t" | "..." | "string" (* pseudo-type for string constant macros *)
    ->
      true
  | _ -> false

let enum_name : Type.enum_type -> string = function
  | { tag = Some tag; _ } -> "enum_" ^ tag
  | { id; _ } -> "__bindomando_enum_" ^ string_of_int id

let rec qualified_type_string ?(parameter = false) ?attributes ?erase_module_id
    types _qualifiers t =
  let open Type in
  match t with
  | Type.Array { type_id; _ } ->
      Format.sprintf "%s carray"
        (qualified_type_string ?erase_module_id ?attributes types
           Type.Type_qualifiers.none
           (Type.Map.find type_id types))
  | Enum e when parameter && is_flag_enum t types ->
      c_to_ocaml_module (enum_name e) ^ ".t list"
  | Enum e -> c_to_ocaml_module (enum_name e) ^ ".t"
  | Struct { tag = Some t; _ } when is_posix_time2_extension t ->
      String.capitalize_ascii t ^ ".t structure"
  | Struct { id; tag = Some t; _ } ->
      let default_name = c_to_ocaml_module ("Struct_" ^ t) ^ ".t structure" in
      Option.fold ~none:default_name
        ~some:(fun erase_id ->
          if id = erase_id then "t structure" else default_name)
        erase_module_id
  | Struct { id; _ } ->
      let typedef = typedef_for_type id types in
      if Option.is_some typedef then
        let default_name =
          c_to_ocaml_module (Option.get (typedef_for_type id types)).name ^ ".t"
        in
        Option.fold ~none:default_name
          ~some:(fun erase_id -> if id = erase_id then "t" else default_name)
          erase_module_id
      else
        let default_name =
          c_to_ocaml_module ("__bindomando_struct_" ^ string_of_int id)
          ^ ".t structure"
        in
        Option.fold ~none:default_name
          ~some:(fun erase_id ->
            if id = erase_id then "t structure" else default_name)
          erase_module_id
  | Function_block _ -> "FIXME1"
  | Function_pointer { id; _ } ->
      c_to_ocaml_module ("Function_pointer_" ^ string_of_int id) ^ ".t"
  | Function_type t ->
      String.concat " -> "
        (List.rev
           (qualified_type_string ?erase_module_id ?attributes types
              t.return.qualifiers
              (Type.Map.find t.return.id types)
           :: List.rev
                (List.map
                   (fun (p : Type.function_parameter) ->
                     qualified_type_string ?erase_module_id types p.qualifiers
                       (Type.Map.find p.id types))
                   t.parameters)))
  | Pointer { type_id; qualifiers; _ } ->
      let pointee =
        qualified_type_string (*?erase_module_id*)
          ?attributes types qualifiers
          (Type.Map.find type_id types)
      and is_string =
        List.exists
          (function
            | Attribute.Null_terminated_string_arg _ -> true | _ -> false)
          (Option.fold ~none:[] ~some:Fun.id attributes)
      and is_non_null =
        List.exists
          (function Attribute.Nonnull _ -> true | _ -> false)
          (Option.fold ~none:[] ~some:Fun.id attributes)
      in
      if is_string && is_non_null then "string"
      else if is_string then "string option"
      else pointee ^ " ptr"
  | (Type_identifier { name; _ } | Typedef { name; _ })
    when is_posix_extension name ->
      identifier_ocaml_type name
  | Type_identifier { name; _ } -> identifier_ocaml_type name
  | Typedef { name; type_id; _ } as typedef ->
      begin match Type.Map.find type_id types with
      | _ when type_is_base_type name -> identifier_ocaml_type name
      | _ when parameter && is_flag_enum typedef types ->
          c_to_ocaml_module name ^ ".t list"
      | _ -> c_to_ocaml_module name ^ ".t"
      end
  | Union { id; tag = Some t; _ } ->
      let default_name = c_to_ocaml_module ("Union_" ^ t) ^ ".t union" in
      Option.fold ~none:default_name
        ~some:(fun erase_id ->
          if id = erase_id then "t union" else default_name)
        erase_module_id
  | Union { id; _ } ->
      let default_name =
        c_to_ocaml_module ("__bindomando_union_" ^ string_of_int id)
        ^ ".t union"
      in
      Option.fold ~none:default_name
        ~some:(fun erase_id ->
          if id = erase_id then "t union" else default_name)
        erase_module_id

let rec qualified_type_value_string ?(parameter = false) ?attributes
    ?erase_module_id config types qualifiers t =
  let skipped_def = skip_type t config in
  let base_name =
    match t with
    | Type.Array { type_id; size = Some s; _ } ->
        Format.sprintf "array %d (%s)" s
          (qualified_type_value_string ?erase_module_id ?attributes config types
             Type.Type_qualifiers.none
             (Type.Map.find type_id types))
    | Type.Array { type_id; _ } ->
        Format.sprintf "F.ptr (%s)"
          (qualified_type_value_string ?erase_module_id ?attributes config types
             Type.Type_qualifiers.none
             (Type.Map.find type_id types))
    | Enum e when parameter && is_flag_enum t types ->
        c_to_ocaml_module (enum_name e) ^ ".t list"
    | Enum e -> c_to_ocaml_module (enum_name e) ^ ".t"
    | Function_block _ -> "FIXME2"
    | Function_pointer { id; _ } ->
        c_to_ocaml_module ("Function_pointer_" ^ string_of_int id) ^ ".t"
    | Function_type t ->
        String.concat " @-> "
          (List.rev
             (("returning ("
              ^ qualified_type_value_string ?erase_module_id config types
                  t.return.qualifiers
                  (Type.Map.find t.return.id types)
              ^ ")")
             :: List.rev
                  (List.map
                     (fun (p : Type.function_parameter) ->
                       qualified_type_value_string ?erase_module_id config types
                         p.qualifiers (Type.Map.find p.id types))
                     t.parameters)))
    | Pointer { type_id; qualifiers; _ } ->
        let pointee =
          qualified_type_value_string ?erase_module_id ?attributes config types
            qualifiers
            (Type.Map.find type_id types)
        and is_string =
          List.exists
            (function
              | Attribute.Null_terminated_string_arg _ -> true | _ -> false)
            (Option.fold ~none:[] ~some:Fun.id attributes)
        and is_non_null =
          List.exists
            (function Attribute.Nonnull _ -> true | _ -> false)
            (Option.fold ~none:[] ~some:Fun.id attributes)
        in
        if is_string && is_non_null then "string"
        else if is_string then "string_opt"
        else "F.ptr (" ^ pointee ^ ")"
    | Struct { tag = Some t; _ } when is_posix_time2_extension t ->
        "(" ^ String.capitalize_ascii t ^ ".t)"
    | Struct { id; tag = Some t; _ } ->
        let default_name = c_to_ocaml_module ("Struct_" ^ t) ^ ".t" in
        Option.fold ~none:default_name
          ~some:(fun erase_id -> if id = erase_id then "t" else default_name)
          erase_module_id
    | Struct { id; _ } ->
        let typedef = typedef_for_type id types in
        if Option.is_some typedef then
          let default_name =
            c_to_ocaml_module (Option.get (typedef_for_type id types)).name
            ^ ".t"
          in
          Option.fold ~none:default_name
            ~some:(fun erase_id -> if id = erase_id then "t" else default_name)
            erase_module_id
        else
          let default_name =
            c_to_ocaml_module ("__bindomando_struct_" ^ string_of_int id) ^ ".t"
          in
          Option.fold ~none:default_name
            ~some:(fun erase_id -> if id = erase_id then "t" else default_name)
            erase_module_id
    | Union { id; tag = Some t; _ } ->
        let default_name = c_to_ocaml_module ("Union_" ^ t) ^ ".t" in
        Option.fold ~none:default_name
          ~some:(fun erase_id -> if id = erase_id then "t" else default_name)
          erase_module_id
    | Union { id; _ } ->
        let default_name =
          c_to_ocaml_module ("__bindomando_union_" ^ string_of_int id) ^ ".t"
        in
        Option.fold ~none:default_name
          ~some:(fun erase_id -> if id = erase_id then "t" else default_name)
          erase_module_id
    | (Type_identifier { name; _ } | Typedef { name; _ })
      when is_posix_extension name ->
        Format.sprintf "(lift_typ Posix_types.%s)" (identifier_ocaml_type name)
    | (Type_identifier { name; _ } | Typedef { name; _ })
      when skipped_def && not (type_is_base_type name) ->
        Format.sprintf "(lift_typ %s.t)" (c_to_ocaml_module name)
    | Type_identifier { name; _ } -> identifier_ocaml_type_value name
    | Typedef { name; _ } when type_is_base_type name ->
        identifier_ocaml_type_value name
    | Typedef { type_id; _ } when parameter && is_flag_enum t types ->
        let underlying_type =
          match Type.Map.find type_id types with
          | Enum { underlying_type_id; _ } ->
              Type.Map.find underlying_type_id types
          | err -> Format.kasprintf failwith "Invalid enum %a" Type.pp err
        in
        qualified_type_value_string ~parameter ?erase_module_id ?attributes
          config types qualifiers underlying_type
    | Typedef { name; _ } -> c_to_ocaml_module name ^ ".t"
  in
  if qualifiers.const then Format.sprintf "const (%s)" base_name else base_name

let field_to_jingoo (t : Type.aggregate_type) types declarations config
    (f : Type.aggregate_field) =
  let ftype = Type.Map.find f.type_id types in

  Tobj
    [
      ("c_name", Tstr f.name);
      ("name", Tstr (c_to_ocaml f.name));
      ( "type",
        Tstr
          (qualified_type_string ~erase_module_id:t.id types f.qualifier ftype)
      );
      ("type_id", Tint f.type_id);
      ("bits", Option.fold ~none:Tnull ~some:box_int f.bitfield);
      ( "type_value",
        Tstr
          (qualified_type_value_string ~erase_module_id:t.id config types
             f.qualifier ftype) );
      ("is_pointer", Tbool (is_pointer f.type_id types));
      ( "module",
        Option.fold ~none:Tnull
          ~some:(fun _ -> Tstr (c_to_ocaml_module f.name))
          (get_agg_id ftype types) );
      ( "docs",
        Option.fold ~none:Tnull
          ~some:(fun s -> box_string (odoc_docs types declarations s))
          f.docs );
    ]

let match_header_declarations (config : Config.t) =
  let open Declaration in
  fun _k v ->
    match v with
    | Function { filename; _ }
    | Typedef { filename; _ }
    | Enum { filename; _ }
    | Struct { filename; _ }
    | Union { filename; _ }
    | Variable { filename; _ }
    | Macro { filename; _ } ->
        not (skip_header filename config)

let match_header_types (config : Config.t) =
  let open Type in
  fun _k v ->
    match v with
    | Array { filename; _ }
    | Enum { filename; _ }
    | Function_block { filename; _ }
    | Function_pointer { filename; _ }
    | Function_type { filename; _ }
    | Type_identifier { filename; _ }
    | Pointer { filename; _ }
    | Struct { filename; _ }
    | Typedef { filename; _ }
    | Union { filename; _ } ->
        not (skip_header filename config)

let typedef_declaration_to_jingoo (types : Type.map) _declarations config
    (decl : Declaration.typedef_declaration) =
  ignore config;
  match Type.Map.find decl.type_id types with
  | Typedef { qualifiers; id; _ } as t ->
      Tobj
        [
          ("MODEL_TYPE", Tstr "Typedef");
          ( "type",
            box_string
              (qualified_type_string ~erase_module_id:id types qualifiers t) );
          ( "type_value",
            box_string
              (qualified_type_value_string ~erase_module_id:id config types
                 qualifiers t) );
          ("type_id", Tint id);
        ]
  | typ -> Format.kasprintf failwith "Inconsistent typedef %a" Type.pp typ

let get_macro_type_name _types (config : Config.t) macro_name =
  List.find_map
    (fun (re, typ) ->
      try if Str.search_forward re macro_name 0 <> -1 then Some typ else None
      with Not_found -> None)
    config.macro_types

let find_type_by_name types type_name =
  let exception Found of Type.t in
  if type_name = "string" then
    Some (Type.Type_identifier { name = "string"; id = -1; filename = "" })
  else if type_name = "bool" then
    Some (Type.Type_identifier { name = "bool"; id = -1; filename = "" })
  else
    try
      Type.Map.iter
        (fun _k (v : Type.t) ->
          match v with
          | (Typedef { name; _ } | Type_identifier { name; _ })
            when name = type_name ->
              raise (Found v)
          | _ -> ())
        types;
      None
    with Found t -> Some t

let macro_to_jingoo types declarations config
    (macro : Declaration.macro_declaration) =
  match
    get_macro_type_name types config macro.name
    |> Fun.flip Option.bind (find_type_by_name types)
  with
  | Some (Typedef { name; _ } as macro_type)
  | Some (Type_identifier { name; _ } as macro_type) ->
      Some
        (Tobj
           [
             ("MODEL_TYPE", Tstr "Constant");
             ("name", Tstr (c_to_ocaml macro.name));
             ("c_name", Tstr macro.name);
             ("c_type", Tstr (if name = "string" then "char *" else name));
             ("value", Tstr macro.value);
             ( "type",
               Tstr
                 (qualified_type_string types Type.Type_qualifiers.none
                    macro_type) );
             ( "type_value",
               Tstr
                 (qualified_type_value_string config types
                    Type.Type_qualifiers.none macro_type) );
             ( "docs",
               Option.fold ~none:Tnull
                 ~some:(fun s -> box_string (odoc_docs types declarations s))
                 macro.docs );
           ])
  | Some t ->
      Logs.debug (fun m -> m "Skipping macro with type %a" Type.pp t);
      None
  | None ->
      Logs.debug (fun m -> m "No mapping for %s" macro.name);
      None

let match_policies policies name =
  List.find_map
    (fun (policy, res) ->
      List.find_map
        (fun re ->
          try
            Str.search_forward re name 0 |> ignore;
            Some policy
          with Not_found -> None)
        res)
    policies
  |> Option.get

let parameter_attributes_to_jingoo attributes =
  Tlist
    (List.fold_left
       (fun acc (attr : Attribute.t) ->
         match attr with
         | Access { access_mode; ref_index; size_index = None } ->
             Tobj
               [
                 ("name", Tstr "access");
                 ( "access_mode",
                   Format.kasprintf box_string "%a" Attribute.pp_access_mode
                     access_mode );
                 ("ref_index", box_int ref_index);
               ]
             :: acc
         | Access { access_mode; ref_index; size_index = Some size_index } ->
             Tobj
               [
                 ("name", Tstr "access");
                 ( "access_mode",
                   Format.kasprintf box_string "%a" Attribute.pp_access_mode
                     access_mode );
                 ("ref_index", Tint ref_index);
                 ("size_index", Tint size_index);
               ]
             :: acc
         | Format (archetype, string_index, first_to_check) ->
             Tobj
               [
                 ("name", Tstr "format");
                 ("archetype", Tstr archetype);
                 ("string_index", Tint string_index);
                 ("first_to_check", Tint first_to_check);
               ]
             :: acc
         | Nonnull _ -> Tobj [ ("name", Tstr "nonnull") ] :: acc
         | Nonnull_if_nonzero (arg_index, arg2_index, None) ->
             Tobj
               [
                 ("name", Tstr "nonnull_if_nonzero");
                 ("arg_index", Tint arg_index);
                 ("arg2_index", Tint arg2_index);
               ]
             :: acc
         | Nonnull_if_nonzero (arg_index, arg2_index, Some arg3_index) ->
             Tobj
               [
                 ("name", Tstr "nonnull_if_nonzero");
                 ("arg_index", Tint arg_index);
                 ("arg2_index", Tint arg2_index);
                 ("arg3_index", Tint arg3_index);
               ]
             :: acc
         | Null_terminated_string_arg _ ->
             Tobj [ ("name", Tstr "null_terminated_string_arg") ] :: acc
         | _ -> acc)
       [] attributes)

let get_concurrency_policy (config : Config.t) name =
  let policies =
    [
      (`Unlocked, config.unlocked);
      (`Lwt_jobs, config.lwt_jobs);
      (`Lwt_preemptive, config.lwt_preemptive);
      (`Sequential, [ Str.regexp ".*" ]);
    ]
  in
  match_policies policies name

let get_errno_policy (config : Config.t) name =
  let policies =
    [
      (`Return_errno, config.return_errno); (`Ignore_errno, [ Str.regexp ".*" ]);
    ]
  in
  match_policies policies name

let function_to_jingoo config types declarations ?definition
    (f : Declaration.function_declaration) (ft : Type.function_type) typ
    typ_value =
  let concurrency_policy =
    match get_concurrency_policy config f.name with
    | `Unlocked -> "unlocked"
    | `Lwt_jobs -> "lwt_jobs"
    | `Lwt_preemptive -> "lwt_preemptive"
    | `Sequential -> "sequential"
  and errno_policy =
    match get_errno_policy config f.name with
    | `Ignore_errno -> "ignore_errno"
    | `Return_errno -> "return_errno"
  in
  let res =
    [
      ("MODEL_TYPE", Tstr "Function");
      ("name", Tstr (c_to_ocaml f.name));
      ("type", Tstr typ);
      ("type_value", Tstr typ_value);
      ("concurrency_policy", Tstr concurrency_policy);
      ("errno_policy", Tstr errno_policy);
      ( "deprecated",
        Option.fold ~none:Tnull ~some:Fun.id
          (List.find_map
             (function
               | Attribute.Deprecated (Some msg, _) -> Some (box_string msg)
               | Attribute.Deprecated _ -> Some (Tbool true)
               | _ -> None)
             (f.attributes @ ft.attributes)) );
      ( "parameters",
        Tobj
          (List.map
             (fun (p : Type.function_parameter) ->
               (c_to_ocaml p.name, Tint p.id))
             ft.parameters) );
      ( "parameter_attributes",
        Tobj
          (List.map
             (fun (p : Type.function_parameter) ->
               (c_to_ocaml p.name, parameter_attributes_to_jingoo p.attributes))
             ft.parameters) );
      ( "docs",
        Option.fold ~none:Tnull
          ~some:(fun s -> box_string (odoc_docs types declarations s))
          f.docs );
    ]
  in
  if Option.is_some definition then
    Tobj (("definition", Tstr (Option.get definition)) :: res)
  else Tobj res

let standard_function_declaration_to_jingoo types declarations config
    (f : Declaration.function_declaration) (ft : Type.function_type) =
  let has_enum_flag_param =
    Option.is_some
      (List.find_opt
         (fun (p : Type.function_parameter) ->
           is_flag_enum (Type.Map.find p.id types) types)
         ft.parameters)
  and has_enum_flag_return_type =
    is_flag_enum (Type.Map.find ft.return.id types) types
  and is_lwt =
    match get_concurrency_policy config f.name with
    | `Lwt_jobs | `Lwt_preemptive -> true
    | _ -> false
  and return_errno = get_errno_policy config f.name = `Return_errno
  and in_array_parameters = find_input_array_parameters ft.parameters in
  let return_type, return_type_value =
    let return_typ = Type.Map.find ft.return.id types in
    match (return_errno, is_lwt) with
    | false, false ->
        ( qualified_type_string ~parameter:true types ft.return.qualifiers
            return_typ,
          qualified_type_value_string ~parameter:true config types
            ft.return.qualifiers return_typ )
    | false, true ->
        ( "("
          ^ qualified_type_string ~parameter:true types ft.return.qualifiers
              return_typ
          ^ ") Lwt.t",
          qualified_type_value_string ~parameter:true config types
            ft.return.qualifiers return_typ )
    | true, false ->
        ( "("
          ^ qualified_type_string ~parameter:true types ft.return.qualifiers
              return_typ
          ^ " * int)",
          qualified_type_value_string ~parameter:true config types
            ft.return.qualifiers return_typ )
    | true, true ->
        ( "("
          ^ qualified_type_string ~parameter:true types ft.return.qualifiers
              return_typ
          ^ " * int) Lwt.t",
          qualified_type_value_string ~parameter:true config types
            ft.return.qualifiers return_typ )
  in
  let parameter_types, parameter_type_values =
    List.split
      (List.mapi
         (fun i (p : Type.function_parameter) ->
           let ptype = Type.Map.find p.id types in
           (* FIXME: ignoring type qualifiers because ctypes throw No match *)
           ( (if
                List.exists
                  (fun (index, _, _) -> index = i + 1)
                  in_array_parameters
              then
                Some
                  (Format.asprintf "((%s) list)"
                     (c_to_ocaml
                        (qualified_type_string ~parameter:true types
                           Type.Type_qualifiers.none
                           (pointee_type types (Type.Map.find p.id types)))))
              else if
                List.exists
                  (fun (_, ref_index, _) -> ref_index = i + 1)
                  in_array_parameters
              then None
              else
                Some
                  (qualified_type_string ~parameter:true
                     ~attributes:p.attributes types
                     Models.Type.Type_qualifiers.none ptype)),
             qualified_type_value_string ~parameter:true
               ~attributes:p.attributes config types
               Models.Type.Type_qualifiers.none ptype ))
         ft.parameters)
  in
  let definition =
    if
      has_enum_flag_return_type
      || has_enum_flag_param
      || not (List.is_empty in_array_parameters)
    then
      Some
        (let wrapper_args =
           List.rev
             (snd
                (List.fold_left
                   (fun (index, acc) (p : Type.function_parameter) ->
                     if
                       List.exists
                         (fun (_, size_index, _) -> size_index = index)
                         in_array_parameters
                     then (index + 1, acc)
                     else (index + 1, c_to_ocaml p.name :: acc))
                   (1, []) ft.parameters))
         and wrapped_args =
           List.mapi
             (fun i (p : Type.function_parameter) ->
               match Type.Map.find p.id types with
               | t when is_flag_enum t types ->
                   Format.sprintf "(%s.write %s)"
                     (match t with
                     | Enum e -> c_to_ocaml_module (enum_name e)
                     | Typedef { name; _ } -> c_to_ocaml_module name
                     | err ->
                         Format.kasprintf failwith "Invalid enum %a" Type.pp err)
                     (c_to_ocaml p.name)
               | _
                 when List.mem (i + 1)
                        (List.map (fun (a, _, _) -> a) in_array_parameters) ->
                   Format.asprintf "(CArray.start (CArray.of_list (%s) %s))"
                     (qualified_type_value_string config types
                        Type.Type_qualifiers.none
                        (pointee_type types (Type.Map.find p.id types)))
                     (c_to_ocaml p.name)
               | _
                 when List.mem (i + 1)
                        (List.map (fun (_, a, _) -> a) in_array_parameters) ->
                   let list_param =
                     Option.get
                       (List.find_map
                          (fun (_, index, param) ->
                            if index = i + 1 then Some param else None)
                          in_array_parameters)
                   in
                   Format.asprintf "(Unsigned.Size_t.of_int (List.length %s))"
                     (c_to_ocaml list_param.name)
               | _ -> c_to_ocaml p.name)
             ft.parameters
         and unwrap_ret =
           let rtype = Type.Map.find ft.return.id types in
           let prefix = if is_lwt then "|> Lwt.map" else "|>" in
           let read_result =
             if has_enum_flag_return_type then
               Format.sprintf "%s.read"
                 (match rtype with
                 | Enum e -> c_to_ocaml_module (enum_name e)
                 | Typedef { name; _ } -> c_to_ocaml_module name
                 | err ->
                     Format.kasprintf failwith "Invalid enum %a" Type.pp err)
             else "Fun.id"
           in
           let result_with_errno =
             if return_errno then
               Format.sprintf "fun (res, errno) -> %s res, errno" read_result
             else read_result
           in
           prefix ^ "(" ^ result_with_errno ^ ")"
         in
         Format.asprintf "let %s %a = (%s %a)%s" (c_to_ocaml f.name)
           Format.(pp_print_list ~pp_sep:pp_print_space pp_print_string)
           wrapper_args (c_to_ocaml f.name)
           Format.(pp_print_list ~pp_sep:pp_print_space pp_print_string)
           wrapped_args unwrap_ret)
    else None
  in

  function_to_jingoo config types declarations ?definition f ft
    (Format.sprintf "%s -> %s"
       (String.concat " -> " (List.filter_map Fun.id parameter_types))
       return_type)
    (Format.sprintf "%s @-> returning (%s)"
       (String.concat " @-> " parameter_type_values)
       return_type_value)

let variadic_function_declaration_to_jingoo types declarations config
    (f : Declaration.function_declaration) (ft : Type.function_type)
    (_, start_index, first_to_check) =
  let return_type, return_type_value =
    let return_typ = Type.Map.find ft.return.id types in
    match
      (get_errno_policy config f.name, get_concurrency_policy config f.name)
    with
    | `Ignore_errno, `Sequential | `Ignore_errno, `Unlocked ->
        ( qualified_type_string types ft.return.qualifiers return_typ,
          qualified_type_value_string config types ft.return.qualifiers
            return_typ )
    | `Ignore_errno, _ ->
        ( qualified_type_string types ft.return.qualifiers return_typ ^ " Lwt.t",
          qualified_type_value_string config types ft.return.qualifiers
            return_typ )
    | `Return_errno, `Sequential | `Return_errno, `Unlocked ->
        ( "("
          ^ qualified_type_string types ft.return.qualifiers return_typ
          ^ " * int)",
          qualified_type_value_string config types ft.return.qualifiers
            return_typ )
    | `Return_errno, _ ->
        ( "("
          ^ qualified_type_string types ft.return.qualifiers return_typ
          ^ " * int) Lwt.t",
          qualified_type_value_string config types ft.return.qualifiers
            return_typ )
  in
  let parameter_types, parameter_type_values =
    List.split
      (List.mapi
         (fun i (p : Type.function_parameter) ->
           let ptype = Type.Map.find p.id types in
           if i + 1 = start_index then ("", "string")
           else if i + 1 = first_to_check then
             ( "('a, Format.formatter, unit," ^ return_type ^ ") format4",
               "string" )
           else
             ( qualified_type_string types p.qualifiers ptype,
               qualified_type_value_string config types p.qualifiers ptype ))
         ft.parameters)
  in
  let rec filter_mapi ?(i = 0) fn = function
    | [] -> []
    | x :: xs ->
        begin match fn i x with
        | Some item -> item :: filter_mapi ~i:(i + 1) fn xs
        | None -> filter_mapi ~i:(i + 1) fn xs
        end
  in
  let wrapper_args =
    filter_mapi
      (fun i _ ->
        if i + 1 = start_index then None
        else if i + 1 = first_to_check then Some "fmt"
        else Some ("arg_" ^ string_of_int i))
      ft.parameters
  in
  let kasprintf_args =
    filter_mapi
      (fun i _ ->
        if i + 1 = start_index then Some {|"%s"|}
        else if i + 1 = first_to_check then None
        else Some ("arg_" ^ string_of_int i))
      ft.parameters
  in
  let definition =
    Format.asprintf "let %s %a = Format.kasprintf (%s %a) fmt"
      (c_to_ocaml f.name)
      Format.(pp_print_list ~pp_sep:pp_print_space pp_print_string)
      wrapper_args (c_to_ocaml f.name)
      Format.(pp_print_list ~pp_sep:pp_print_space pp_print_string)
      kasprintf_args
  in
  function_to_jingoo config types declarations ~definition f ft
    (String.concat " -> " (List.filter (( <> ) String.empty) parameter_types)
    ^ "-> 'a")
    (Format.sprintf "%s @-> returning (%s)"
       (String.concat " @-> " parameter_type_values)
       return_type_value)

let rec function_declaration_to_jingoo (types : Type.map) declarations config
    (f : Declaration.function_declaration) =
  let ft =
    match Type.Map.find f.type_id types with
    | Function_type ft -> ft
    | err -> Format.kasprintf failwith "Invalid function type %a" Type.pp err
  in
  let all_attrs = f.attributes @ ft.attributes in

  if not (List.is_empty ft.attributes) then
    Logs.debug (fun m ->
        m "Function declaration %s with attributes %a" f.name
          Format.(pp_print_list Attribute.pp)
          all_attrs);

  match
    List.find_opt (function Attribute.Format _ -> true | _ -> false) all_attrs
  with
  | Some (Format (archetype, index, start))
    when archetype = "printf" || archetype = "__printf__" ->
      variadic_function_declaration_to_jingoo types declarations config f ft
        (archetype, index, start)
  | _ -> standard_function_declaration_to_jingoo types declarations config f ft

and enum_declaration_to_jingoo (types : Type.map) _declarations config
    (t : Declaration.enum_declaration) =
  ignore (types, config);
  Tobj
    [
      ("MODEL_TYPE", Tstr "Enum");
      ("id", Tint t.type_id);
      ("tag", box_string t.tag);
    ]

and struct_decl_to_jingoo (types : Type.map) _declarations (config : Config.t)
    (s : Declaration.struct_declaration) =
  ignore (types, config);
  Tobj
    [
      ("MODEL_TYPE", Tstr "Struct");
      ("tag", Tstr s.tag);
      ("type_id", Tint s.type_id);
    ]

and union_decl_to_jingoo types _declarations config
    (t : Declaration.union_declaration) =
  ignore (types, config);
  Tobj
    [
      ("MODEL_TYPE", Tstr "Union");
      ("tag", Tstr t.tag);
      ("type_id", Tint t.type_id);
    ]

and variable_decl_to_jingoo types _declarations config
    (t : Declaration.variable_declaration) =
  let typ = Type.Map.find t.type_id types in
  Tobj
    [
      ("MODEL_TYPE", Tstr "Variable");
      ("c_name", Tstr t.name);
      ("name", Tstr (c_to_ocaml t.name));
      ("type", Tstr (qualified_type_string types t.qualifiers typ));
      ( "type_value",
        Tstr (qualified_type_value_string config types t.qualifiers typ) );
    ]

and declarations_to_jingoo types declarations config =
  let open Declaration in
  ignore config;
  Tobj
    (List.rev
       (Declaration.Map.fold
          (fun key decl acc ->
            if not (skip_declaration decl config) then
              begin match decl with
              | Function f ->
                  ( key,
                    function_declaration_to_jingoo types declarations config f
                  )
                  :: acc
              | Typedef t ->
                  ( key,
                    typedef_declaration_to_jingoo types declarations config t )
                  :: acc
              | Enum t ->
                  (key, enum_declaration_to_jingoo types declarations config t)
                  :: acc
              | Struct t ->
                  (key, struct_decl_to_jingoo types declarations config t)
                  :: acc
              | Union t ->
                  (key, union_decl_to_jingoo types declarations config t) :: acc
              | Variable t ->
                  (key, variable_decl_to_jingoo types declarations config t)
                  :: acc
              | Macro macro ->
                  let m = macro_to_jingoo types declarations config macro in
                  if m <> None then (key, Option.get m) :: acc else acc
              end
            else acc)
          declarations []))

let array_type_to_jingoo types declarations config (t : Type.array_type) =
  ignore (declarations, config);
  let name = "array_" ^ string_of_int t.id in
  Tobj
    [
      ("MODEL_TYPE", Tstr "Array");
      ( "type",
        Tstr (qualified_type_string types Type.Type_qualifiers.none (Array t))
      );
      ("module", Tstr (c_to_ocaml_module name));
      ("size", Option.fold ~none:Tnull ~some:box_int t.size);
      ("type_id", Tint t.type_id);
      ( "type_value",
        Tstr
          (qualified_type_value_string config types Type.Type_qualifiers.none
             (Array t)) );
    ]

let enum_type_to_jingoo ?(typedef : Type.typedef option) types declarations
    config (e : Type.enum_type) =
  ignore declarations;
  let open Type in
  let name, c_name, id =
    match (typedef, e.tag) with
    | None, None ->
        let name = "__bindomando_enum_" ^ string_of_int e.id in
        (name, name, e.id)
    | None, Some tag ->
        let name = "enum_" ^ tag in
        (c_to_ocaml name, tag, e.id)
    | Some { name; id; _ }, _ -> (c_to_ocaml name, name, id)
  and underlying_type = Type.Map.find e.underlying_type_id types
  and skip =
    match typedef with
    | Some t -> skip_type (Typedef t) config
    | None -> skip_type (Enum e) config
  in
  Logs.debug (fun m -> m "%s: name=%s skip_type=%B" __FUNCTION__ name skip);
  Tobj
    [
      ("MODEL_TYPE", Tstr "Enum");
      ("id", Tint id);
      ("c_name", Tstr c_name);
      ("name", Tstr name);
      ("skip", Tbool skip);
      ( "typedef",
        Option.fold ~none:Tnull
          ~some:(fun (t : Type.typedef) -> Tint t.id)
          typedef );
      ("tag", Option.fold ~none:Tnull ~some:box_string e.tag);
      ( "type",
        Tstr
          (qualified_type_string types Type.Type_qualifiers.none
             (Option.fold ~none:(Type.Enum e)
                ~some:(fun t -> Typedef t)
                typedef)) );
      ("module", Tstr (c_to_ocaml_module name));
      ( "type_value",
        Tstr
          (qualified_type_value_string config types Type.Type_qualifiers.none
             (Option.fold ~none:(Type.Enum e)
                ~some:(fun t -> Typedef t)
                typedef)) );
      ( "underlying_type",
        Tstr
          (qualified_type_string types Type.Type_qualifiers.none underlying_type)
      );
      ( "underlying_type_value",
        Tstr
          (qualified_type_value_string config types Type.Type_qualifiers.none
             underlying_type) );
      ( "underlying_type_module",
        Tstr (identifier_ocaml_underlying_type_module underlying_type) );
      ( "enumeration",
        Tlist
          (List.map
             (fun (v : Type.enumeration) ->
               Tobj
                 [
                   ("c_name", box_string v.name);
                   ("variant_name", box_string (c_to_ocaml_variant v.name));
                   ("name", box_string (c_to_ocaml v.name));
                   ( "docs",
                     Option.fold ~none:Tnull
                       ~some:(fun s ->
                         box_string (odoc_docs types declarations s))
                       v.docs );
                 ])
             e.enumeration) );
      ( "flag_enum",
        Tbool
          (Option.is_some
             (List.find_map
                (function Attribute.Flag_enum -> Some true | _ -> None)
                e.attributes)) );
      ( "deprecated",
        Option.fold ~none:Tnull ~some:Fun.id
          (List.find_map
             (function
               | Attribute.Deprecated (Some msg, _) -> Some (box_string msg)
               | Attribute.Deprecated _ -> Some (Tbool true)
               | _ -> None)
             e.attributes) );
      ( "docs",
        Option.fold ~none:Tnull
          ~some:(fun s -> box_string (odoc_docs types declarations s))
          (if Option.is_some typedef then (Option.get typedef).docs else e.docs)
      );
      ("text", Tstr e.text);
      ("is_typedef", Tbool (Option.is_some typedef));
      ("agg_id", Option.fold ~none:Tnull ~some:box_int e.agg_id);
    ]

let function_pointer_type_to_jingoo types _declarations config
    (t : Type.pointer_type) =
  let open Type in
  let module_name = Format.sprintf "Function_pointer_%d" t.id in
  let fn_type = Type.Map.find t.type_id types in
  let parameters, agg_id =
    match fn_type with
    | Function_type { parameters; _ } ->
        (parameters, get_agg_id (Function_pointer t) types)
    | _ -> failwith "Invalid function type"
  in
  Tobj
    [
      ("MODEL_TYPE", Tstr "Function_pointer");
      ("id", Tint t.id);
      ("type_id", Tint t.type_id);
      ("module", Tstr module_name);
      ("type", Tstr (module_name ^ ".t Ctypes.static_funptr"));
      ("type_value", Tstr ("F.static_funptr " ^ module_name ^ ".t"));
      ("fn_type", box_string (qualified_type_string types t.qualifiers fn_type));
      ( "fn_type_value",
        box_string
          (qualified_type_value_string config types t.qualifiers fn_type) );
      ("skip", Tbool (skip_type (Pointer t) config));
      ( "parameters",
        Tobj
          (List.map
             (fun (p : Type.function_parameter) ->
               (c_to_ocaml p.name, Tint p.id))
             parameters) );
      ( "parameter_attributes",
        Tobj
          (List.map
             (fun (p : Type.function_parameter) ->
               (c_to_ocaml p.name, parameter_attributes_to_jingoo p.attributes))
             parameters) );
      ("agg_id", Option.fold ~none:Tnull ~some:box_int agg_id);
    ]

let function_type_to_jingoo types _declarations config (t : Type.function_type)
    =
  let skip = skip_type (Function_type t) config in
  Tobj
    [
      ("MODEL_TYPE", Tstr "Function_type");
      ("id", Tint t.id);
      ("module", Tstr ("Function_type_" ^ string_of_int t.id));
      ("filename", Tstr t.filename);
      ( "type",
        Tstr
          (qualified_type_string types Type.Type_qualifiers.none
             (Function_type t)) );
      ( "type_value",
        Tstr
          (qualified_type_value_string config types Type.Type_qualifiers.none
             (Function_type t)) );
      ("skip", Tbool skip);
      ("agg_id", Option.fold ~none:Tnull ~some:box_int t.agg_id);
    ]

let type_identifier_to_jingoo types declarations config
    (t : Type.type_identifier) =
  ignore (types, declarations);
  Tobj
    [
      ("MODEL_TYPE", Tstr "Type_identifier");
      ("id", Tint t.id);
      ("c_name", Tstr t.name);
      ("name", Tstr (identifier_ocaml_type t.name));
      ( "type",
        box_string
          (qualified_type_string types Type.Type_qualifiers.none
             (Type_identifier t)) );
      ( "type_value",
        box_string
          (qualified_type_value_string config types Type.Type_qualifiers.none
             (Type_identifier t)) );
      ( "skip",
        Tbool (type_is_base_type t.name || skip_type (Type_identifier t) config)
      );
      ("dependencies", Tlist []);
    ]

let rec get_typedef_final_type_id types t =
  match t with
  | Type.Array { id; _ }
  | Enum { id; _ }
  | Function_block { id; _ }
  | Function_pointer { id; _ }
  | Function_type { id; _ }
  | Pointer { id; _ }
  | Struct { id; _ }
  | Type_identifier { id; _ }
  | Union { id; _ } ->
      id
  | Typedef { type_id; _ } ->
      get_typedef_final_type_id types (Type.Map.find type_id types)

let rec typedef_type_to_jingoo (types : Type.map)
    (declarations : Declaration.map) (config : Config.t) (t : Type.typedef) =
  ignore declarations;
  Logs.debug (fun m -> m "%s: %a" __FUNCTION__ Type.pp_typedef t);
  match Type.Map.find t.type_id types with
  | Array { id; _ } as target ->
      Tobj
        [
          ("MODEL_TYPE", Tstr "Array");
          ("id", Tint id);
          ("skip", Tbool (skip_type (Typedef t) config));
          ("type", box_string (qualified_type_string types t.qualifiers target));
          ( "type_value",
            box_string
              (qualified_type_value_string config types t.qualifiers target) );
          ("type_id", Tint t.type_id);
          ("docs", Option.fold ~none:Tnull ~some:box_string t.docs);
          ( "docs",
            Option.fold ~none:Tnull
              ~some:(fun s -> box_string (odoc_docs types declarations s))
              t.docs );
          ("is_typedef", Tbool true);
        ]
  | Type_identifier _
  | Enum { tag = Some _; _ }
  | Struct { tag = Some _; _ }
  | Union { tag = Some _; _ }
  | Typedef _ ->
      Tobj
        [
          ("MODEL_TYPE", Tstr "Typedef");
          ("id", Tint t.id);
          ("module", Tstr (c_to_ocaml_module t.name));
          ("name", Tstr (c_to_ocaml t.name));
          ("c_name", Tstr t.name);
          ("skip", Tbool (skip_type (Typedef t) config));
          ( "type",
            box_string (qualified_type_string types t.qualifiers (Typedef t)) );
          ( "type_value",
            box_string
              (qualified_type_value_string config types t.qualifiers (Typedef t))
          );
          ("type_id", Tint t.type_id);
          ( "docs",
            Option.fold ~none:Tnull
              ~some:(fun s -> box_string (odoc_docs types declarations s))
              t.docs );
          ("final_type_id", Tint (get_typedef_final_type_id types (Typedef t)));
          ("is_typedef", Tbool true);
        ]
  | Enum ({ tag; attributes; _ } as e) ->
      if Option.is_some tag then
        Tobj
          [
            ("MODEL_TYPE", Tstr "Typedef");
            ("id", Tint t.id);
            ("module", Tstr (c_to_ocaml_module t.name));
            ("name", Tstr (c_to_ocaml t.name));
            ("c_name", Tstr t.name);
            ("skip", Tbool (skip_type (Typedef t) config));
            ( "type",
              box_string (qualified_type_string types t.qualifiers (Typedef t))
            );
            ( "type_value",
              box_string
                (qualified_type_value_string config types t.qualifiers
                   (Typedef t)) );
            ("type_id", Tint t.type_id);
            ( "docs",
              Option.fold ~none:Tnull
                ~some:(fun s -> box_string (odoc_docs types declarations s))
                t.docs );
            ("final_type_id", Tint (get_typedef_final_type_id types (Typedef t)));
            ("is_typedef", Tbool true);
            ( "flag_enum",
              Tbool
                (Option.is_some
                   (List.find_map
                      (function Attribute.Flag_enum -> Some true | _ -> None)
                      attributes)) );
          ]
      else enum_type_to_jingoo ~typedef:t types declarations config e
  | Function_block { id; _ } as target ->
      Tobj
        [
          ("MODEL_TYPE", Tstr "Function_block");
          ("id", Tint id);
          ("skip", Tbool (skip_type (Typedef t) config));
          ("type", box_string (qualified_type_string types t.qualifiers target));
          ( "type_value",
            box_string
              (qualified_type_value_string config types t.qualifiers target) );
          ("type_id", Tint t.type_id);
          ( "docs",
            Option.fold ~none:Tnull
              ~some:(fun s -> box_string (odoc_docs types declarations s))
              t.docs );
          ("is_typedef", Tbool true);
        ]
  | Function_type { id; parameters; _ } as fn_type ->
      Tobj
        [
          ("MODEL_TYPE", Tstr "Function_pointer");
          ("id", Tint t.id);
          ("name", Tstr (c_to_ocaml t.name));
          ("c_name", Tstr t.name);
          ("module", Tstr (c_to_ocaml_module t.name));
          ("skip", Tbool (skip_type (Typedef t) config));
          ( "type",
            box_string (qualified_type_string types t.qualifiers (Typedef t)) );
          ( "type_value",
            box_string
              (qualified_type_value_string config types t.qualifiers (Typedef t))
          );
          ( "fn_type",
            box_string (qualified_type_string types t.qualifiers fn_type) );
          ( "fn_type_value",
            box_string
              (qualified_type_value_string config types t.qualifiers fn_type) );
          ("type_id", Tint id);
          ( "parameters",
            Tobj
              (List.map
                 (fun (p : Type.function_parameter) ->
                   (c_to_ocaml p.name, Tint p.id))
                 parameters) );
          ( "parameter_attributes",
            Tobj
              (List.map
                 (fun (p : Type.function_parameter) ->
                   ( c_to_ocaml p.name,
                     parameter_attributes_to_jingoo p.attributes ))
                 parameters) );
          ( "docs",
            Option.fold ~none:Tnull
              ~some:(fun s -> box_string (odoc_docs types declarations s))
              t.docs );
          ("is_typedef", Tbool true);
        ]
  | Function_pointer { type_id; _ } ->
      let fn_type = Type.Map.find type_id types in
      let parameters =
        match fn_type with
        | Function_type { parameters; _ } -> parameters
        | _ -> failwith "Invalid function pointer"
      in
      Tobj
        [
          ("MODEL_TYPE", Tstr "Function_pointer");
          ("id", Tint t.id);
          ("name", Tstr (c_to_ocaml t.name));
          ("c_name", Tstr t.name);
          ("module", Tstr (c_to_ocaml_module t.name));
          ("skip", Tbool (skip_type (Typedef t) config));
          ( "type",
            box_string (qualified_type_string types t.qualifiers (Typedef t)) );
          ( "type_value",
            box_string
              (qualified_type_value_string config types t.qualifiers (Typedef t))
          );
          ( "fn_type",
            box_string (qualified_type_string types t.qualifiers fn_type) );
          ( "fn_type_value",
            box_string
              (qualified_type_value_string config types t.qualifiers fn_type) );
          ("type_id", Tint type_id);
          ( "parameters",
            Tobj
              (List.map
                 (fun (p : Type.function_parameter) ->
                   (c_to_ocaml p.name, Tint p.id))
                 parameters) );
          ( "parameter_attributes",
            Tobj
              (List.map
                 (fun (p : Type.function_parameter) ->
                   ( c_to_ocaml p.name,
                     parameter_attributes_to_jingoo p.attributes ))
                 parameters) );
          ( "docs",
            Option.fold ~none:Tnull
              ~some:(fun s -> box_string (odoc_docs types declarations s))
              t.docs );
          ("is_typedef", Tbool true);
        ]
  | Pointer { type_id; _ } as target ->
      let type_id =
        match Type.Map.find type_id types with
        | Array { type_id; _ } ->
            begin match typedef_for_type type_id types with
            | Some { id; _ } -> id
            | _ -> type_id
            end
        | Function_block { id; _ }
        | Function_type { id; _ }
        | Function_pointer { id; _ }
        | Struct { id; _ }
        | Union { id; _ }
        | Enum { id; _ }
        | Pointer { id; _ } ->
            begin match typedef_for_type id types with
            | Some { id; _ } -> id
            | _ -> type_id
            end
        | Typedef { id; _ } | Type_identifier { id; _ } -> id
      in
      Tobj
        [
          ("MODEL_TYPE", Tstr "Pointer");
          ("id", Tint t.id);
          ("type_id", Tint type_id);
          ("name", Tstr (c_to_ocaml t.name));
          ("c_name", Tstr t.name);
          ("module", Tstr (c_to_ocaml_module t.name));
          ("skip", Tbool (skip_type (Typedef t) config));
          ("type", box_string (qualified_type_string types t.qualifiers target));
          ( "type_value",
            box_string
              (qualified_type_value_string config types t.qualifiers target) );
          ( "docs",
            Option.fold ~none:Tnull
              ~some:(fun s -> box_string (odoc_docs types declarations s))
              t.docs );
          ("is_typedef", Tbool true);
        ]
  | Struct target ->
      struct_type_to_jingoo ~typedef:t types declarations config target
  | Union target ->
      union_type_to_jingoo ~typedef:t types declarations config target

and struct_type_to_jingoo ?(typedef : Type.typedef option) types declarations
    config (t : Type.aggregate_type) =
  ignore (types, declarations, config);
  let name, id =
    match (typedef, t.tag) with
    | None, None -> ("__bindomando_struct_" ^ string_of_int t.id, t.id)
    | None, Some tag -> ("struct_" ^ tag, t.id)
    | Some typedef, _ -> (typedef.name, typedef.id)
  and skip =
    match typedef with
    | Some t -> skip_type (Typedef t) config
    | None -> skip_type (Struct t) config
  in

  Tobj
    [
      ("MODEL_TYPE", Tstr "Struct");
      ("id", Tint id);
      ("tag", Option.fold ~none:Tnull ~some:box_string t.tag);
      ("skip", Tbool skip);
      ("name", Tstr name);
      ( "typedef",
        Option.fold ~none:Tnull
          ~some:(fun (t : Type.typedef) -> Tint t.id)
          typedef );
      ( "type",
        Tstr
          (qualified_type_string types Type.Type_qualifiers.none
             (if Option.is_some typedef then Typedef (Option.get typedef)
              else Struct t)) );
      ( "type_value",
        Tstr
          (qualified_type_value_string config types Type.Type_qualifiers.none
             (if Option.is_some typedef then Typedef (Option.get typedef)
              else Struct t)) );
      ("module", Tstr (c_to_ocaml_module name));
      ("text", Tstr t.text);
      ( "fields",
        Option.fold ~none:(Tlist [])
          ~some:(fun fields ->
            box_list
              (List.map (field_to_jingoo t types declarations config) fields))
          t.fields );
      ( "docs",
        Option.fold ~none:Tnull
          ~some:(fun s -> box_string (odoc_docs types declarations s))
          t.docs );
      ("is_typedef", Tbool (Option.is_some typedef));
    ]

and union_type_to_jingoo ?(typedef : Type.typedef option) types declarations
    config (t : Type.aggregate_type) =
  ignore (types, declarations, config);
  let name =
    match (typedef, t.tag) with
    | None, None -> "__bindomando_union_" ^ string_of_int t.id
    | None, Some tag -> "union_" ^ tag
    | Some typedef, _ -> typedef.name
  and skip =
    match typedef with
    | Some t -> skip_type (Typedef t) config
    | None -> skip_type (Union t) config
  in
  Tobj
    [
      ("MODEL_TYPE", Tstr "Union");
      ("id", Tint t.id);
      ("tag", Option.fold ~none:Tnull ~some:box_string t.tag);
      ("skip", Tbool skip);
      ("name", Tstr name);
      ( "typedef",
        Option.fold ~none:Tnull
          ~some:(fun (t : Type.typedef) -> Tint t.id)
          typedef );
      ( "type",
        Tstr (qualified_type_string types Type.Type_qualifiers.none (Union t))
      );
      ( "type_value",
        Tstr
          (qualified_type_value_string config types Type.Type_qualifiers.none
             (Union t)) );
      ("module", Tstr (c_to_ocaml_module name));
      ("text", Tstr t.text);
      ( "fields",
        Option.fold ~none:(Tlist [])
          ~some:(fun fields ->
            box_list
              (List.map (field_to_jingoo t types declarations config) fields))
          t.fields );
      ( "docs",
        Option.fold ~none:Tnull
          ~some:(fun s -> box_string (odoc_docs types declarations s))
          t.docs );
      ("is_typedef", Tbool (Option.is_some typedef));
    ]

and types_to_jingoo types declarations config =
  ignore (config, declarations);
  let open Type in
  let untagged_type_ids =
    Type.Map.fold
      (fun key value acc ->
        match (match_header_types config key value, value) with
        | true, Enum { tag = None; id; _ }
        | true, Struct { tag = None; id; _ }
        | true, Union { tag = None; id; _ }
        | true, Function_pointer { id; _ } ->
            id :: acc
        | _ -> acc)
      types []
  in
  let untagged_with_typedef =
    Type.Map.fold
      (fun _key value acc ->
        match value with
        | Typedef { type_id; _ } when List.mem type_id untagged_type_ids ->
            type_id :: acc
        | _ -> acc)
      types []
  in
  let function_type_with_pointer =
    Type.Map.fold
      (fun key value acc ->
        match (match_header_types config key value, value) with
        | true, Function_pointer { type_id; _ } -> type_id :: acc
        | _ -> acc)
      types []
  in
  List.rev
    (List.fold_left
       (fun acc (key, (t : Type.t)) ->
         match t with
         | Array a ->
             ( string_of_int key,
               array_type_to_jingoo types declarations config a )
             :: acc
         | Enum ({ id; _ } as t) when not (List.mem id untagged_with_typedef) ->
             (string_of_int key, enum_type_to_jingoo types declarations config t)
             :: acc
         | Enum _ -> acc
         | Function_block _ -> acc
         | Function_pointer ({ id; _ } as t)
           when not (List.mem id untagged_with_typedef) ->
             ( string_of_int key,
               function_pointer_type_to_jingoo types declarations config t )
             :: acc
         | Function_pointer _ -> acc
         | Function_type ({ id; _ } as t)
           when List.mem id function_type_with_pointer ->
             ( string_of_int key,
               function_type_to_jingoo types declarations config t )
             :: acc
         | Function_type _ -> acc
         | Type_identifier t ->
             ( string_of_int key,
               type_identifier_to_jingoo types declarations config t )
             :: acc
         | Pointer _ -> acc
         | Struct ({ id; _ } as t) when not (List.mem id untagged_with_typedef)
           ->
             ( string_of_int key,
               struct_type_to_jingoo types declarations config t )
             :: acc
         | Struct _ -> acc
         | Union ({ id; _ } as t) when not (List.mem id untagged_with_typedef)
           ->
             ( string_of_int key,
               union_type_to_jingoo types declarations config t )
             :: acc
         | Union _ -> acc
         | Typedef t ->
             ( string_of_int key,
               typedef_type_to_jingoo types declarations config t )
             :: acc)
       []
       (Type.map_to_depsorted_list types))

let basename ?(kwargs = []) args =
  ignore kwargs;
  let path =
    match args with
    | Tstr path -> path
    | err ->
        Format.kasprintf failwith "Invalid invocation of basename: %a" pp_tvalue
          err
  and suffix =
    match
      List.find_map (fun (k, v) -> if k = "suffix" then Some v else None) kwargs
    with
    | Some (Tstr suffix) -> suffix
    | _ -> ""
  in
  let filename = List.hd (List.rev (String.split_on_char '/' path)) in
  if suffix <> String.empty && String.ends_with ~suffix filename then
    Tstr (String.sub filename 0 (String.length filename - String.length suffix))
  else Tstr filename

let make_environment types declarations config =
  let types_obj = types_to_jingoo types declarations config in
  Tobj
    [
      ( "declarations",
        declarations_to_jingoo types
          (Declaration.Map.filter
             (match_header_declarations config)
             declarations)
          config );
      ("types", Tobj types_obj);
      ("config", Config.to_jingoo config);
      ("basename", Tfun basename);
      ( "get_type",
        Tfun
          (fun ?kwargs t ->
            ignore kwargs;
            let res =
              match t with
              | Tint t ->
                  Option.fold ~none:Tnull ~some:Fun.id
                    (List.assoc_opt (string_of_int t) types_obj)
              | _ -> Tnull
            in
            Logs.debug (fun m -> m "get_type %a: %a" pp_tvalue t pp_tvalue res);
            res) );
    ]
