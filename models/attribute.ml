open Treesitter

type access_mode =
  | Read_only
  | Read_write
  | Write_only
  | None_
[@@deriving show]

type access = {
  access_mode : access_mode;
  ref_index : int;
  size_index : int option;
}
[@@deriving show]

type enum_extensibility =
  | Open
  | Closed
[@@deriving show]

type t =
  | Access of access
  | Counted_by of int
  | Deprecated of string option * string option
  | Enum_extensibility of enum_extensibility
  | Flag_enum
  | Format of string * int * int
  | Malloc of string option * int option
  | Nonnull of int list
  | Nonnull_if_nonzero of int * int * int option
  | Nonstring
  | Null_terminated_string_arg of int option
  | Other of string
  | Returns_nonnull
  | Visibility of string
  | Warn_unused_result
[@@deriving show]

let parse_access_mode node : access_mode option =
  match Node.text node with
  | "read_only" -> Some Read_only
  | "read_write" -> Some Read_write
  | "write_only" -> Some Write_only
  | "none" -> Some None_
  | _ -> None

let parse_int_value node =
  let open Expression in
  let rec parse_expression_value = function
    | Integer { value; _ } -> value
    | Unary_expression { operator; argument } ->
        if operator = "+" then parse_expression_value argument
        else if operator = "-" then
          Option.map (( * ) (-1)) (parse_expression_value argument)
        else None
    | Binary_expression { operator; operands = l, r } ->
        begin match (parse_expression_value l, parse_expression_value r) with
        | Some l, Some r ->
            if operator = "+" then Some (l + r)
            else if operator = "-" then Some (l - r)
            else if operator = "*" then Some (l * r)
            else if operator = "/" then Some (l * r)
            else None
        | _ -> None
        end
    | _ -> None
  in
  parse_expression_value (Expression.parse node)

let parse_access_attribute = function
  | [ access; ref_index ] ->
      Option.map
        (fun access_mode ->
          Access
            {
              access_mode;
              ref_index = Option.get (parse_int_value ref_index);
              size_index = None;
            })
        (parse_access_mode access)
  | [ access; ref_index; size_index ] ->
      Option.map
        (fun access_mode ->
          Access
            {
              access_mode;
              ref_index = Option.get (parse_int_value ref_index);
              size_index = parse_int_value size_index;
            })
        (parse_access_mode access)
  | rest ->
      Logs.err (fun m ->
          m "Unhandled attribute access(%s)"
            (String.concat " " (List.map Node.text rest)));
      None

let parse_counted_by = function
  | count :: [] -> Option.map (fun s -> Counted_by s) (parse_int_value count)
  | _ -> None

let parse_visibility_attribute = function
  | visibility :: [] -> Some (Visibility (Node.text visibility))
  | rest ->
      Logs.warn (fun m ->
          m "Unhandled visibility parameters: %s"
            (String.concat " " (List.map Node.text rest)));
      None

let parse_format_attribute = function
  | [ archetype; string_index; first_to_check ] ->
      Logs.debug (fun m ->
          m "%s: archetype:%s string_index:%S first_to_check:%S" __FUNCTION__
            (Node.text archetype) (Node.text string_index)
            (Node.text first_to_check));
      begin match
        (parse_int_value string_index, parse_int_value first_to_check)
      with
      | Some string_index, Some first_to_check ->
          Some
            (Format
               (String.trim (Node.text archetype), string_index, first_to_check))
      | _ -> None
      end
  | rest ->
      Logs.warn (fun m ->
          m "Unhandled format attribute parameters: %s"
            (String.concat " " (List.map Node.text rest)));
      None

let parse_malloc_attribute = function
  | [] -> Some (Malloc (None, None))
  | deallocator :: [] -> Some (Malloc (Some (Node.text deallocator), None))
  | [ deallocator; ptr_index ] ->
      Some (Malloc (Some (Node.text deallocator), parse_int_value ptr_index))
  | deallocator :: ptr_index :: rest ->
      Logs.warn (fun m ->
          m "Unhandled malloc format parameters: %s"
            (String.concat " " (List.map Node.text rest)));
      Some (Malloc (Some (Node.text deallocator), parse_int_value ptr_index))

let parse_nonnull_attribute parameters =
  Some (Nonnull (List.filter_map Fun.id (List.map parse_int_value parameters)))

let parse_nonnull_if_nonzero_attribute args =
  match List.map parse_int_value args with
  | [ Some arg_index; Some arg2_index ] ->
      Some (Nonnull_if_nonzero (arg_index, arg2_index, None))
  | Some arg_index :: Some arg2_index :: arg3_index :: _ ->
      Some (Nonnull_if_nonzero (arg_index, arg2_index, arg3_index))
  | _ -> None

let parse_null_terminated_string_arg = function
  | [] -> Some (Null_terminated_string_arg None)
  | n :: [] -> Some (Null_terminated_string_arg (parse_int_value n))
  | rest ->
      Logs.warn (fun m ->
          m "Unhandled null_terminated_string_arg attribute parameters: %s"
            (String.concat " " (List.map Node.text rest)));
      None

let parse_enum_extensibility = function
  | n :: [] when Node.text n = "open" -> Some (Enum_extensibility Open)
  | n :: [] when Node.text n = "closed" -> Some (Enum_extensibility Closed)
  | rest ->
      Logs.warn (fun m ->
          m "Unhandled enum extensibility parameters: %s"
            (String.concat " " (List.map Node.text rest)));
      None

let parse_opt_string_expression node =
  match Expression.parse node with String_literal l -> Some l | _ -> None

let parse_attribute node : t option =
  Logs.debug (fun m ->
      m "Parsing attribute node\n%s\n%s" (Node.string node) (Node.text node));
  let rec _make_string_from_parameter ?(acc = "") p =
    match Node.typ p with
    | "identifier" -> acc ^ Node.text p
    | "concatenated_string" ->
        Seq.fold_left
          (fun acc s -> _make_string_from_parameter ~acc s)
          acc (Node.named_children p)
    | "string_literal" ->
        _make_string_from_parameter ~acc (Option.get (Node.named_child p 0))
    | "escape_sequence" -> acc ^ Node.text p
    | "string_content" -> acc ^ Node.text p
    | t -> failwith ("Unexpected string content type " ^ t)
  in

  let name = Option.map Node.text (Node.child_by_field_name node "name")
  and parameters =
    Option.fold ~none:[]
      ~some:(fun child -> List.of_seq (Node.named_children child))
      (Node.child_by_field_name node "parameters")
  in

  match name with
  | Some "access" -> parse_access_attribute parameters
  | Some "counted_by" -> parse_counted_by parameters
  | Some "deprecated" | Some "__deprecated__" ->
      begin match List.map parse_opt_string_expression parameters with
      | [] -> Some (Deprecated (None, None))
      | msg :: [] -> Some (Deprecated (msg, None))
      | [ msg; replacement ] -> Some (Deprecated (msg, replacement))
      | msg :: replacement :: rest ->
          Logs.debug (fun m ->
              m "Unexpected extra argument to deprecated attr: %a"
                Format.(
                  pp_print_list (pp_print_option (fun f n -> fprintf f "%s" n)))
                rest);
          Some (Deprecated (msg, replacement))
      end
  | Some "enum_extensibility" | Some "__enum_extensibility__" ->
      parse_enum_extensibility parameters
  | Some "flag_enum" | Some "__flag_enum__" -> Some Flag_enum
  | Some "format" | Some "__format__" -> parse_format_attribute parameters
  | Some "malloc" | Some "__malloc__" -> parse_malloc_attribute parameters
  | Some "nonnull" -> parse_nonnull_attribute parameters
  | Some "nonnull_if_nonzero" -> parse_nonnull_if_nonzero_attribute parameters
  | Some "nonstring" -> Some Nonstring
  | Some "null_terminated_string_arg" ->
      parse_null_terminated_string_arg parameters
  | Some "Returns_nonnull" -> Some Returns_nonnull
  | Some "warn_unused_result" -> Some Warn_unused_result
  | Some "visibility" | Some "__visibility__" ->
      parse_visibility_attribute parameters
  | _ ->
      Logs.err (fun m ->
          m "FIXME: other %a %s"
            Format.(pp_print_option pp_print_string)
            name (Node.string node));
      Some (Other (Node.text node))

let parse_c23_attribute node : t option =
  Logs.debug (fun m ->
      m "Parsing attribute node\n%s\n%s" (Node.string node) (Node.text node));
  let rec _make_string_from_parameter ?(acc = "") p =
    match Node.typ p with
    | "identifier" -> acc ^ Node.text p
    | "concatenated_string" ->
        Seq.fold_left
          (fun acc s -> _make_string_from_parameter ~acc s)
          acc (Node.named_children p)
    | "string_literal" ->
        _make_string_from_parameter ~acc (Option.get (Node.named_child p 0))
    | "escape_sequence" -> acc ^ Node.text p
    | "string_content" -> acc ^ Node.text p
    | t -> failwith ("Unexpected string content type " ^ t)
  in

  let prefix = Option.map Node.text (Node.child_by_field_name node "prefix")
  and name = Option.map Node.text (Node.child_by_field_name node "name")
  and parameters =
    Option.fold ~none:[]
      ~some:(fun child -> List.of_seq (Node.named_children child))
      (Node.child_by_field_name node "parameters")
  in
  let attr_name =
    match (prefix, name) with
    | Some prefix, Some name -> prefix ^ "::" ^ name
    | None, Some name -> name
    | _ -> ""
  in

  match attr_name with
  | "gnu::access" ->
      Logs.debug (fun m ->
          m "Parsing attributes for gnu::access: %a %a"
            Format.(
              pp_print_list ~pp_sep:pp_print_space (fun f n ->
                  Format.fprintf f "%s" (Node.string n)))
            parameters
            Format.(
              pp_print_list ~pp_sep:pp_print_space (fun f n ->
                  Format.fprintf f "%s" (Node.text n)))
            parameters);
      parse_access_attribute parameters
  | "gnu::counted_by" | "clang::counted_by" -> parse_counted_by parameters
  | "gnu::deprecated" | "deprecated" ->
      begin match List.map parse_opt_string_expression parameters with
      | [] -> Some (Deprecated (None, None))
      | msg :: [] -> Some (Deprecated (msg, None))
      | [ msg; replacement ] -> Some (Deprecated (msg, replacement))
      | msg :: replacement :: rest ->
          Logs.debug (fun m ->
              m "Unexpected extra argument to deprecated attr: %a"
                Format.(
                  pp_print_list (pp_print_option (fun f n -> fprintf f "%s" n)))
                rest);
          Some (Deprecated (msg, replacement))
      end
  | "clang::enum_extensibility" -> parse_enum_extensibility parameters
  | "clang::flag_enum" -> Some Flag_enum
  | "gnu::format" -> parse_format_attribute parameters
  | "gnu::malloc" -> parse_malloc_attribute parameters
  | "gnu::nonnull" -> parse_nonnull_attribute parameters
  | "gnu::nonnull_if_nonzero" -> parse_nonnull_if_nonzero_attribute parameters
  | "gnu::nonstring" -> Some Nonstring
  | "gnu::null_terminated_string_arg" ->
      parse_null_terminated_string_arg parameters
  | "gnu::returns_nonnull" -> Some Returns_nonnull
  | "gnu::warn_unused_result" | "gnu::warn_unused" -> Some Warn_unused_result
  | "gnu::visibility" -> parse_visibility_attribute parameters
  | _ ->
      Logs.err (fun m ->
          m "FIXME: other %a %s"
            Format.(pp_print_option pp_print_string)
            name (Node.string node));
      Some (Other (Node.text node))

let parse_c23_attributes attrs node =
  Seq.fold_left
    (fun acc attribute ->
      match parse_c23_attribute attribute with
      | Some attr -> attr :: acc
      | None -> acc)
    attrs
    (Node.named_children_by_type node "attribute")

let parse_attribute_list attrs node =
  Seq.fold_left
    (fun acc attribute ->
      match parse_attribute attribute with
      | Some attr -> attr :: acc
      | None -> acc)
    attrs
    (Node.named_children_by_type node "attribute")

let parse_attribute_specifier attrs node =
  Seq.fold_left
    (fun acc attribute_list -> parse_attribute_list acc attribute_list)
    attrs
    (Node.named_children_by_type node "attribute_list")

let parse ?(attributes = []) node =
  let attrs =
    (* GCC-style attributes *)
    Seq.fold_left
      (fun acc attribute_specifier ->
        parse_attribute_specifier acc attribute_specifier)
      attributes
      (Node.named_children_by_type node "attribute_specifier")
  in
  Seq.fold_left
    (* C23+ attributes *)
    (fun acc attribute_declaration ->
      parse_c23_attributes acc attribute_declaration)
    attrs
    (Node.named_children_by_type node "attribute_declaration")

let applies_to_parameter i = function
  | Access { ref_index; _ } when ref_index = i + 1 -> true
  | Counted_by _ -> false
  | Deprecated _ -> false
  | Enum_extensibility _ -> false
  | Flag_enum -> false
  | Format (_, string_index, _) when string_index = i + 1 -> true
  | Malloc _ -> false
  | Nonnull [] -> true
  | Nonnull l when List.mem (i + 1) l -> true
  | Nonnull_if_nonzero (arg_index, _, _) when arg_index = i + 1 -> true
  | Null_terminated_string_arg None -> true
  | Null_terminated_string_arg (Some n) when n = i + 1 -> true
  | _ -> false

let applies_to_return = function
  | Malloc _ -> true
  | Returns_nonnull -> true
  | _ -> false
