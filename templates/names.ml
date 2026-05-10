let numeric = Str.regexp "^[0-9]"
let non_alpha = Str.regexp "^[_0-9]"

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
