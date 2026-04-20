open Treesitter

let directive_re = Str.regexp {|# \([0-9]+\)|}
let pragma_re = Str.regexp {|# *pragma|}
let undef_re = Str.regexp {|# *undef|}
let directive_arg_re = Str.regexp {|"\([^"]*\)".*|}

let parse_cpp_call node =
  let directive =
    Node.text (Option.get (Node.child_by_field_name node "directive"))
  in
  let argument =
    Node.text (Option.get (Node.child_by_field_name node "argument"))
  in
  if Str.string_match directive_re directive 0 then
    let line = int_of_string (Str.matched_group 1 directive) in
    if Str.string_match directive_arg_re argument 0 then
      let filename = Str.matched_group 1 argument in
      Some (filename, line)
    else None
  else if Str.string_match pragma_re directive 0 then (
    Logs.debug (fun m -> m "Ignoring #pragma\n");
    None)
  else if Str.string_match undef_re directive 0 then None
  else (
    Logs.warn (fun m -> m "unknown directive %s\n" (Node.text node));
    None)
