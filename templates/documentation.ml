let to_odoc _types declarations docs =
  let open Models.Declaration in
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
      let symname = Str.matched_group 2 m in
      let before = try Str.matched_group 1 m with Not_found -> "" in

      begin match Map.find symname declarations with
      | Function { name; _ } -> before ^ "{!" ^ Names.c_to_ocaml name ^ "}"
      | Macro { name; _ } ->
          before ^ "{!Constants." ^ Names.c_to_ocaml name ^ "}"
      | Typedef { name; _ } ->
          before ^ "{!" ^ Names.c_to_ocaml_module name ^ ".type-t}"
      | Enum { tag; _ } | Struct { tag; _ } | Union { tag; _ } ->
          before ^ "{!" ^ Names.c_to_ocaml tag ^ "}"
      | _ | (exception Not_found) -> m
      end)
  |> Str.global_substitute fncall (fun m ->
      let symname = Str.matched_group 2 m in
      let before = try Str.matched_group 1 m with Not_found -> "" in

      begin match Map.find symname declarations with
      | Function { name; _ } | Macro { name; _ } | Variable { name; _ } ->
          before ^ "{!" ^ Names.c_to_ocaml name ^ "}()"
      | _ | (exception Not_found) -> m
      end)
  |> Str.global_replace code_span {|[\1]|}
  |> Str.global_substitute sa_re (fun m ->
      let symbol_name = Str.matched_group 2 m in
      match Map.find symbol_name declarations with
      | Function { name; _ } -> "{b See also} {!" ^ Names.c_to_ocaml name ^ "}"
      | Typedef { name; _ } ->
          "{b See also} {!" ^ Names.c_to_ocaml_module name ^ ".type-t}"
      | Variable { name; _ } -> "{b See also} {!" ^ Names.c_to_ocaml name ^ "}"
      | Macro { name; _ } ->
          "{b See also} {!Constants." ^ Names.c_to_ocaml name ^ "}"
      | Struct { tag; _ } | Union { tag; _ } | Enum { tag; _ } ->
          "{b See also} {!" ^ Names.c_to_ocaml_module tag ^ ".type-t}"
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
