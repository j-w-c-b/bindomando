type t =
  | Identifier of string
  | Assignment of {
      identifier : t;
      value : t;
    }
  | String_literal of string
  | Unary_expression of {
      operator : string;
      argument : t;
    }
  | Binary_expression of {
      operator : string;
      operands : t * t;
    }
  | Integer of {
      value : int option;
      suffix : string option;
      original_value : string;
    }
  | Float of {
      value : float;
      suffix : string option;
    }
  | Char of string
  | Call of {
      fn : string;
      parameters : t list;
    }
[@@deriving show]

let hexadecimal_prefix = "0[xX]"
let digit_sequence = {|\([0-9]\('?[0-9]\)*\)|}
let hexadecimal_digit_sequence = {|\([0-9a-fA-F]\('?[0-9a-fA-F]\)*\)|}
let integer_suffix = {|[Uu]?\(ll?\|LL?\|wb\|WB\)?|}
let integer_suffix_expr = Printf.ksprintf Str.regexp {|\(%s\)$|} integer_suffix
let digit = {|[0-9]|}
let octal_digit = {|[0-7]|}
let nonzero_digit = {|[1-9]|}

let decimal_constant =
  Printf.ksprintf Str.regexp {|^\(-?%s\('?%s\)*\(%s\)?\|0%s\)$|} nonzero_digit
    digit integer_suffix integer_suffix

let octal_constant = Printf.ksprintf Str.regexp {|^0\('?%s\)*$|} octal_digit

let hexadecimal_constant =
  Printf.ksprintf Str.regexp {|^-?%s%s\(%s\)?$|} hexadecimal_prefix
    hexadecimal_digit_sequence integer_suffix

let binary_constant =
  Printf.ksprintf Str.regexp {|^0[bB][01]\('?[01]\)*\(%s\)?$|} integer_suffix

let fractional_constant =
  Printf.sprintf {|\(%s?\.%s\|%s\.\)|} digit_sequence digit_sequence
    digit_sequence

let exponent_part = Printf.sprintf {|\([eE][-+]?%s\)|} digit_sequence
let floating_suffix = {|\(f\|l\|F\|L\|df\|dd\|dl\|DF\|DD\|DL\)|}
let floating_suffix_expr = Printf.ksprintf Str.regexp {|\(%s\)|} floating_suffix

let decimal_floating_constant =
  Printf.ksprintf Str.regexp {|^-?\(\(%s%s?%s?\)\|\(%s%s%s?\)\)$|}
    fractional_constant exponent_part floating_suffix digit_sequence
    exponent_part floating_suffix

let hexadecimal_fractional_constant =
  Printf.sprintf {|\(\(%s?\.%s\)\|%s\.\)|} hexadecimal_digit_sequence
    hexadecimal_digit_sequence hexadecimal_digit_sequence

let binary_exponent_part = {|\([pP][-+]?\([0-9]\('?[0-9]\)*\)\)|}
let hexadecimal_floating_suffix = {|\([FfLl]\)|}

let hexadecimal_floating_constant =
  Printf.ksprintf Str.regexp {|^-?\(\(%s%s%s%s?\)\|\(%s%s%s%s?\)\)$|}
    hexadecimal_prefix hexadecimal_fractional_constant binary_exponent_part
    hexadecimal_floating_suffix hexadecimal_prefix hexadecimal_digit_sequence
    binary_exponent_part hexadecimal_floating_suffix

let separators = Str.regexp {|'|}

let parse_integer_suffix str =
  match Str.search_forward integer_suffix_expr str 0 with
  | exception Not_found -> None
  | _i -> Some (String.lowercase_ascii (Str.matched_group 0 str))

let parse_floating_suffix str =
  match Str.search_forward floating_suffix_expr str 0 with
  | exception Not_found -> None
  | _i -> Some (String.lowercase_ascii (Str.matched_group 0 str))

let parse_integer format str =
  let str = Str.global_replace separators "" str in
  let value =
    try Scanf.sscanf str format (fun s -> Some s)
    with Scanf.Scan_failure s ->
      Logs.err (fun m -> m "%s, using original_value %s" s str);
      None
  in
  let suffix = parse_integer_suffix str in
  Integer { value; suffix; original_value = str }

let parse_decimal_literal str = parse_integer "%d" str
let parse_octal_literal str = parse_integer "%o" str
let parse_hexadecimal_literal str = parse_integer "0x%x" str
let parse_binary_literal str = parse_integer "%i" str

let parse_decimal_floating_literal str =
  Float
    {
      value =
        Scanf.sscanf (Str.global_replace separators "" str) "%f" (fun f -> f);
      suffix = parse_floating_suffix str;
    }

let parse_hexadecimal_floating_literal str =
  Float
    {
      value =
        Scanf.sscanf (Str.global_replace separators "" str) "%h" (fun h -> h);
      suffix = parse_floating_suffix str;
    }

let rec parse node =
  let open Treesitter in
  Logs.debug (fun m ->
      m "Parsing expression node %s %s" (Node.text node) (Node.string node));
  match Node.typ node with
  | "attribute_expression" ->
      let child = Option.get (Node.named_child node 0) in
      parse child
  | "unary_expression" ->
      let op = Node.text (Option.get (Node.child node 0)) in
      let arg = parse (Option.get (Node.child_by_field_name node "argument")) in
      Unary_expression { operator = op; argument = arg }
  | "number_literal" -> parse_number_literal (String.trim (Node.text node))
  | "identifier" -> Identifier (Node.text node)
  | "binary_expression" | "attribute_binary_expression" ->
      let left = parse (Option.get (Node.child_by_field_name node "left")) in
      let right = parse (Option.get (Node.child_by_field_name node "right")) in
      let op = Node.text (Option.get (Node.child node 1)) in
      Binary_expression { operator = op; operands = (left, right) }
  | "char_literal" -> Char (Node.text node)
  | "string_literal" ->
      String_literal
        (Option.fold ~none:"" ~some:Node.text (Node.named_child node 0))
  | "concatenated_string" ->
      String_literal
        (Format.sprintf "%S"
           (String.concat ""
              (List.rev
                 (Seq.fold_left
                    (fun acc node ->
                      match parse node with
                      | String_literal l -> l :: acc
                      | _ -> acc)
                    []
                    (Node.named_children_by_type node "string_literal")))))
  | "parenthesized_expression" -> parse (Option.get (Node.named_child node 0))
  | "call_expression" -> parse_call_expression node
  | "cast_expression" ->
      parse (Option.get (Node.child_by_field_name node "value"))
  | "assignment_expression" ->
      let identifier = parse (Option.get (Node.child_by_field_name node "left"))
      and value = parse (Option.get (Node.child_by_field_name node "right")) in
      Assignment { identifier; value }
  | "ERROR" -> parse (Option.get (Node.named_child node 0))
  | _ ->
      Format.kasprintf failwith "unhandled node: %s: %s" (Node.string node)
        (Node.text node)

and parse_call_expression node =
  let open Treesitter in
  let fn = Option.get (Node.child_by_field_name node "function") in
  let arguments = Option.get (Node.child_by_field_name node "arguments") in
  Call
    {
      fn = Node.text fn;
      parameters =
        List.of_seq (Seq.map (fun n -> parse n) (Node.named_children arguments));
    }

and parse_number_literal str =
  if Str.string_match decimal_constant str 0 then parse_decimal_literal str
  else if Str.string_match octal_constant str 0 then parse_octal_literal str
  else if Str.string_match hexadecimal_constant str 0 then
    parse_hexadecimal_literal str
  else if Str.string_match binary_constant str 0 then parse_binary_literal str
  else if Str.string_match decimal_floating_constant str 0 then
    parse_decimal_floating_literal str
  else if Str.string_match hexadecimal_floating_constant str 0 then
    parse_hexadecimal_floating_literal str
  else failwith ("Invalid number literal: " ^ str)
