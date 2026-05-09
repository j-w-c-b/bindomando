open Treesitter
open Effect
open Effect.Shallow

type _ Effect.t +=
  | Parse_end : (Type.map * Declaration.map) Effect.t
  | Get_filename : string Effect.t
  | Get_id : int Effect.t
  | Set_filename : string -> unit Effect.t
  | Get_type : (Type.t -> bool) -> Type.t option Effect.t
  | Add_type : Type.t -> unit Effect.t
  | Add_declaration : Declaration.t -> unit Effect.t

let log_err loc fmt =
  Format.kasprintf
    (fun s ->
      Logs.err (fun m -> m "%s: %s" loc s);
      failwith s)
    fmt

let rec is_pointer = function
  | Type.Pointer _ -> true
  | Function_pointer _ -> true
  | Typedef { type_id; _ } ->
      is_pointer
        (Option.get (perform (Get_type (fun t -> Type.type_id t = type_id))))
  | _ -> false

let parse_type_qualifiers node =
  Seq.fold_left
    (fun (qualifiers : Type.Type_qualifiers.t) node ->
      match Node.text node with
      | "volatile" -> { qualifiers with volatile = true }
      | "const" -> { qualifiers with const = true }
      | "restrict" -> { qualifiers with restrict = true }
      | "atomic" | "_Atomic" -> { qualifiers with atomic = true }
      | "_Nonnull" -> { qualifiers with nonnull = true }
      | "_Nullable" -> { qualifiers with nullable = true }
      | "_Noreturn" -> { qualifiers with noreturn = true }
      | "__extension__" as qualifier ->
          Logs.debug (fun m -> m "Ignoring qualifier %s" qualifier);
          qualifiers
      | s -> failwith ("Unexpected type qualifier " ^ s))
    Type.Type_qualifiers.none
    (Node.named_children_by_type node "type_qualifier")

let get_id : Type.t -> int = function
  | Array { id; _ }
  | Enum { id; _ }
  | Function_block { id; _ }
  | Function_pointer { id; _ }
  | Function_type { id; _ }
  | Type_identifier { id; _ }
  | Pointer { id; _ }
  | Struct { id; _ }
  | Typedef { id; _ }
  | Union { id; _ } ->
      id

let rec decay_array_to_pointer (arr : Type.array_type) type_qualifiers =
  let pointee =
    match perform (Get_type (fun t -> get_id t = arr.type_id)) with
    | Some (Type.Array pointee) ->
        decay_array_to_pointer pointee Type.Type_qualifiers.none
    | Some p -> p
    | None -> failwith "Internal type error"
  in
  let pointee_id = get_id pointee in
  match
    perform
      (Get_type
         (function
         | Pointer p
           when p.type_id = pointee_id
                && p.qualifiers = type_qualifiers
                && p.agg_id = None ->
             true
         | _ -> false))
  with
  | Some p -> p
  | None ->
      let ptr =
        Type.Pointer
          {
            id = perform Get_id;
            qualifiers = type_qualifiers;
            type_id = get_id pointee;
            filename = perform Get_filename;
            agg_id = None;
          }
      in
      perform (Add_type ptr);
      ptr

let get_type_by_identifier name =
  match
    perform
      (Get_type
         (function
         | Type_identifier t -> t.name = name
         | Typedef t -> t.name = name
         | _ -> false))
  with
  | Some t -> t
  | None ->
      let t =
        Type.Type_identifier
          { name; id = perform Get_id; filename = perform Get_filename }
      in
      perform (Add_type t);
      t

let get_pointer ?agg_id typ qualifiers =
  Logs.debug (fun m -> m "Making pointer to type %a" Type.pp typ);
  let id = perform Get_id in
  let t : Type.t =
    match typ with
    | Function_type _ ->
        Function_pointer
          {
            id;
            qualifiers;
            type_id = get_id typ;
            filename = perform Get_filename;
            agg_id;
          }
    | _ ->
        Pointer
          {
            id;
            qualifiers;
            type_id = get_id typ;
            filename = perform Get_filename;
            agg_id;
          }
  in
  Logs.debug (fun m ->
      m "Making pointer to type %a: id: %d type_id:%d" Type.pp typ id
        (get_id typ));
  perform (Add_type t);
  t

let get_array_type typ array_size : Type.t =
  match
    perform
      (Get_type
         (function
         | Array { type_id; size; _ }
           when type_id = get_id typ && size = array_size ->
             true
         | _ -> false))
  with
  | Some (Array t) -> Array t
  | _ ->
      let t =
        Type.Array
          {
            id = perform Get_id;
            type_id = get_id typ;
            size = array_size;
            filename = perform Get_filename;
          }
      in
      perform (Add_type t);
      t

let get_function_type ?agg_id return parameters attributes =
  match
    perform
      (Get_type
         (function
         | Function_type t
           when t.return = return
                && t.parameters = parameters
                && t.agg_id = agg_id ->
             true
         | _ -> false))
  with
  | Some t -> t
  | None ->
      let t =
        Type.Function_type
          {
            id = perform Get_id;
            return;
            parameters;
            filename = perform Get_filename;
            attributes;
            agg_id;
          }
      in
      perform (Add_type t);
      t

let get_block_type ?agg_id function_type qualifiers =
  match
    perform
      (Get_type
         (function
         | Function_block t
           when t.type_id = get_id function_type && t.qualifiers = qualifiers ->
             true
         | _ -> false))
  with
  | Some t -> t
  | None ->
      let t =
        Type.Function_block
          {
            id = perform Get_id;
            qualifiers;
            type_id = get_id function_type;
            filename = perform Get_filename;
            agg_id;
          }
      in
      perform (Add_type t);
      t

let node_is_forward_doxygen_comment node =
  let text = Node.text node in
  let forward_comment_re =
    Str.regexp "/\\(\\*\\*\\|\\*!\\|\\*\\*!\\)[ \t\r\n]"
  in
  Logs.debug (fun m ->
      m "%s: typ=%s text=%s" __FUNCTION__ (Node.typ node) (Node.text node));
  Node.typ node = "comment" && Str.string_match forward_comment_re text 0

let node_is_backward_doxygen_comment node =
  let backward_comment_re = Str.regexp "/\\(\\*\\*\\<\\|\\*!<\\)[ \t\r\n]" in
  Logs.debug (fun m ->
      m "%s: typ=%s text=%s" __FUNCTION__ (Node.typ node) (Node.text node));
  let text = Node.text node in
  Node.typ node = "comment" && Str.string_match backward_comment_re text 0

let parse_docs node =
  Logs.debug (fun m ->
      m "%s: prev is %s" __FUNCTION__
        (Option.fold ~none:"" ~some:Node.typ (Node.prev_named_sibling node)));
  Logs.debug (fun m ->
      m "%s: next is %s" __FUNCTION__
        (Option.fold ~none:"" ~some:Node.typ (Node.next_named_sibling node)));
  let comment =
    match (Node.prev_named_sibling node, Node.next_named_sibling node) with
    | Some prev, _ when node_is_forward_doxygen_comment prev ->
        Some (Node.text prev)
    | _, Some next when node_is_backward_doxygen_comment next ->
        Some (Node.text next)
    | _ -> None
  in
  Logs.debug (fun m ->
      m "%s: comment is %a" __FUNCTION__
        Format.(pp_print_option pp_print_string)
        comment);
  match comment with
  | Some comment ->
      let start_re =
        Str.regexp "^/\\(\\*\\*\\|\\*!\\|\\*\\*!\\|\\*\\*<\\|\\*!<\\)[ \t\r\n]"
      and end_re = Str.regexp "[ \t\r\n]*\\**/$"
      and leading_ss = Str.regexp "[ \t]*\\**\\([ \t]?\\(.*\\)\\)" in
      Some
        (comment
        |> Str.replace_first start_re ""
        |> Str.replace_first end_re ""
        |> String.split_on_char '\n'
        |> List.map (fun s ->
            if Str.string_match leading_ss s 0 then Str.replace_matched {|\2|} s
            else s)
        |> String.concat "\n      "
        |> String.trim)
  | _ -> None

let rec parse_typedef node =
  let type_node = Option.get (Node.child_by_field_name node "type")
  and qualifiers = parse_type_qualifiers node
  and attributes = Attribute.parse node
  and declarators = Node.named_children_by_field_name node "declarator"
  and docs = parse_docs node in
  Logs.debug (fun m ->
      m "Parsing typedef %s qualifiers: %a attributes: %a declarators: %a"
        (Node.text type_node) Type.Type_qualifiers.pp qualifiers
        Format.(pp_print_list ~pp_sep:(fun f () -> fprintf f ", ") Attribute.pp)
        attributes
        Format.(
          pp_print_list
            ~pp_sep:(fun f () -> fprintf f ", ")
            (fun f node -> fprintf f "%s" (Node.text node)))
        (List.of_seq declarators));
  let type_model = parse_type type_node in
  List.iter
    (fun decl_node ->
      let name, typ, qualifiers =
        parse_declarator type_model qualifiers decl_node
      in
      let filename = perform Get_filename and id = perform Get_id in
      Logs.debug (fun m ->
          m "Adding typedef with id %d type_id %d" id (get_id typ));
      perform
        (Add_type
           (Type.Typedef
              {
                name = Option.get name;
                id;
                attributes;
                filename;
                type_id = get_id typ;
                qualifiers;
                docs;
              }));
      perform
        (Add_declaration
           (Declaration.Typedef
              {
                name = Option.get name;
                type_id = id;
                filename = perform Get_filename;
              })))
    (List.rev (List.of_seq declarators))

and parse_declaration node =
  Logs.debug (fun m ->
      m "%s: text=%s string=%s" __FUNCTION__ (Node.text node) (Node.string node));
  let type_model =
    parse_type (Option.get (Node.child_by_field_name node "type"))
  and qualifiers = parse_type_qualifiers node
  and attributes = Attribute.parse node
  and declarators = Node.named_children_by_field_name node "declarator"
  and docs = parse_docs node in
  List.iter
    (fun decl_node ->
      if Node.typ decl_node <> "gnu_asm_expression" then
        let name, decl, type_qualifiers =
          parse_declarator ~attributes type_model qualifiers decl_node
        in
        match decl with
        | Function_type t ->
            let f =
              Declaration.Function
                {
                  name = Option.get name;
                  type_id = t.id;
                  attributes;
                  filename = perform Get_filename;
                  docs;
                }
            in
            perform (Add_declaration f)
        | Array { id; _ }
        | Enum { id; _ }
        | Struct { id; _ }
        | Union { id; _ }
        | Pointer { id; _ }
        | Function_block { id; _ }
        | Function_pointer { id; _ }
        | Type_identifier { id; _ }
        | Typedef { id; _ } ->
            let t =
              Declaration.Variable
                {
                  name = Option.get name;
                  type_id = id;
                  qualifiers = type_qualifiers;
                  filename = perform Get_filename;
                }
            in
            perform (Add_declaration t))
    (List.rev (List.of_seq declarators))

and parse_macro node =
  Logs.debug (fun m ->
      m "Parsing macro @[%s@] @[%s@]" (Node.string node) (Node.text node));
  let name = Node.text (Option.get (Node.child_by_field_name node "name"))
  and docs = parse_docs node in
  match Node.child_by_field_name node "value" with
  | Some value ->
      let t =
        Declaration.Macro
          {
            name;
            value = Node.text value;
            filename = perform Get_filename;
            docs;
          }
      in
      perform (Add_declaration t)
  | None -> ()

and parse_enum_specifier ?agg_id node =
  let open Type in
  let tag = Option.map Node.text (Node.child_by_field_name node "name")
  and body = Node.child_by_field_name node "body"
  and docs = parse_docs node in
  let text = Option.fold ~none:"" ~some:Node.text body in
  let old_enum =
    match
      perform
        (Get_type
           (function
           | Enum { tag = Some t; _ } when Some t = tag -> true
           | _ -> false))
    with
    | Some (Enum t) -> Some t
    | _ -> None
  in
  let id = match old_enum with Some { id; _ } -> id | _ -> perform Get_id in
  let enumerators =
    Option.fold ~none:Seq.empty
      ~some:(fun body -> Node.named_children_by_type body "enumerator")
      body
  in
  let enumeration =
    List.rev
      (Seq.fold_left
         (fun acc node -> parse_enumeration node :: acc)
         [] enumerators)
  and attributes = Attribute.parse node
  and underlying_type_name =
    Option.fold ~none:"int" ~some:Node.text
      (Node.child_by_field_name node "underlying_type")
  in
  let underlying_type =
    match
      perform
        (Get_type
           (function
           | Type_identifier { name; _ } | Typedef { name; _ } ->
               name = underlying_type_name
           | _ -> false))
    with
    | Some t -> get_id t
    | None ->
        let t =
          {
            id = perform Get_id;
            name = underlying_type_name;
            filename = "<stdin>";
          }
        in
        perform (Add_type (Type_identifier t));
        t.id
  in
  if Option.is_none old_enum || Option.is_some body then (
    let new_enum =
      {
        id;
        filename = perform Get_filename;
        tag;
        underlying_type_id = underlying_type;
        enumeration;
        text;
        attributes;
        docs;
        agg_id;
      }
    in
    perform (Add_type (Enum new_enum));
    new_enum)
  else Option.get old_enum

and parse_enumeration node : Type.enumeration =
  let name = Node.text (Option.get (Node.child_by_field_name node "name"))
  and attributes = Attribute.parse node in
  { name; attributes; docs = parse_docs node }

and parse_aggregate_specifier typ node : Type.aggregate_type =
  let agg_tag = Option.map Node.text (Node.child_by_field_name node "name")
  and body = Node.child_by_field_name node "body"
  and docs = parse_docs node in
  let text = Option.fold ~none:"" ~some:Node.text body in
  let old_agg =
    match
      perform
        (Get_type
           (function
           | Struct { tag; _ } when Option.is_some tag ->
               typ = "struct" && tag = agg_tag
           | Union { tag; _ } when Option.is_some tag ->
               typ = "union" && tag = agg_tag
           | _ -> false))
    with
    | Some (Struct t) -> Some t
    | Some (Union t) -> Some t
    | None ->
        let agg : Type.aggregate_type =
          {
            id = perform Get_id;
            tag = agg_tag;
            fields = None;
            text;
            filename = perform Get_filename;
            docs;
          }
        in
        if typ = "struct" then perform (Add_type (Struct agg))
        else perform (Add_type (Union agg));
        Some agg
    | _ -> None
  in
  let id = match old_agg with Some { id; _ } -> id | _ -> perform Get_id
  and body = Node.child_by_field_name node "body" in
  let fields =
    Option.map
      (fun children ->
        List.rev
          (Seq.fold_left
             (fun acc f ->
               match Node.typ f with
               | "field_declaration" -> parse_field_declaration ~agg_id:id acc f
               | nonfield ->
                   Logs.debug (fun m ->
                       m "Non-field %s %s" nonfield (Node.text f));
                   acc)
             [] children))
      (Option.map Node.named_children body)
  in
  if Option.is_none old_agg || Option.is_some fields then (
    let new_agg : Type.aggregate_type =
      { id; tag = agg_tag; fields; text; filename = perform Get_filename; docs }
    in
    let new_typ =
      if typ = "union" then Type.Union new_agg else Struct new_agg
    in
    perform (Add_type new_typ);
    new_agg)
  else Option.get old_agg

and parse_field_declaration ?agg_id fields node =
  Logs.debug (fun m ->
      m "%s: %s %s" __FUNCTION__ (Node.string node) (Node.text node));
  let type_model =
    parse_type ?agg_id (Option.get (Node.child_by_field_name node "type"))
  and type_qualifiers = parse_type_qualifiers node
  and bitfield =
    Seq.fold_left
      (fun acc node ->
        if Node.typ node = "bitfield_clause" then
          Some
            (int_of_string (Node.text (Option.get (Node.named_child node 0))))
        else acc)
      None (Node.named_children node)
  and docs = parse_docs node in
  Seq.fold_left
    (fun acc declarator ->
      let c_name, field, field_qualifiers =
        parse_declarator ?agg_id type_model type_qualifiers declarator
      in
      ({
         name = Option.get c_name;
         qualifier = field_qualifiers;
         type_id = get_id field;
         bitfield;
         docs;
       }
        : Type.aggregate_field)
      :: acc)
    fields
    (Node.named_children_by_field_name node "declarator")

and parse_function_declaration node =
  Logs.info (fun m ->
      m "%s: node %s %s" __FUNCTION__ (Node.text node) (Node.string node))

and parse_type ?agg_id node =
  match Node.typ node with
  | "primitive_type" | "type_identifier" | "sized_type_specifier" ->
      get_type_by_identifier (Node.text node)
  | "struct_specifier" -> Struct (parse_aggregate_specifier "struct" node)
  | "union_specifier" -> Struct (parse_aggregate_specifier "union" node)
  | "enum_specifier" -> Enum (parse_enum_specifier ?agg_id node)
  | _ ->
      log_err __FUNCTION__ "Not implemented: %s: %s" (Node.text node)
        (Node.string node)

and parse_declarator ?agg_id ?(attributes = []) type_model type_qualifiers node
    : string option * Type.t * Type.Type_qualifiers.t =
  match Node.typ node with
  | "type_identifier" | "identifier" | "field_identifier" | "primitive_type" ->
      (Some (Node.text node), type_model, type_qualifiers)
  | "pointer_declarator" ->
      Logs.debug (fun m ->
          m "Processing pointer, type_model is %a type_qualifiers %a" Type.pp
            type_model Type.Type_qualifiers.pp type_qualifiers);
      let pointer_model = get_pointer ?agg_id type_model type_qualifiers in
      let decl_node = Option.get (Node.child_by_field_name node "declarator") in
      let decl_qualifiers = parse_type_qualifiers node in
      parse_declarator ?agg_id pointer_model decl_qualifiers decl_node
  | "abstract_pointer_declarator" ->
      let pointer_model = get_pointer ?agg_id type_model type_qualifiers in
      let decl_node = Node.child_by_field_name node "declarator" in
      begin match decl_node with
      | Some decl_node ->
          let decl_qualifiers = parse_type_qualifiers decl_node in
          parse_declarator ?agg_id pointer_model decl_qualifiers decl_node
      | None -> (None, pointer_model, Type.Type_qualifiers.none)
      end
  | "parenthesized_declarator" | "abstract_parenthesized_declarator" ->
      parse_declarator ?agg_id type_model type_qualifiers
        (Option.get (Node.named_child node 0))
  | "function_declarator" | "abstract_function_declarator" ->
      if Node.child_by_field_name node "declarator" = None then
        Logs.debug (fun m ->
            m "no declarator for %s %s"
              Node.(string (parent (parent node)))
              Node.(text (parent (parent node))));
      let attributes = Attribute.parse ~attributes node in
      Logs.debug (fun m ->
          m "Attributes for function declarator: %a"
            Format.(pp_print_list Attribute.pp)
            attributes);
      let parameters =
        match
          List.rev
            (Seq.fold_lefti
               (fun acc i p ->
                 match Node.typ p with
                 | "comment" -> acc
                 | _ -> make_function_parameter i p attributes :: acc)
               []
               (Node.named_children
                  (Option.get (Node.child_by_field_name node "parameters"))))
        with
        | [] ->
            let open Type in
            let void_type = get_type_by_identifier "void" in
            let void_param : function_parameter =
              {
                id = get_id void_type;
                name = "()";
                qualifiers = Type_qualifiers.none;
                attributes = [];
              }
            in
            [ void_param ]
        | parameters -> parameters
      and return : Type.function_return =
        {
          id = get_id type_model;
          qualifiers = type_qualifiers;
          attributes =
            (if is_pointer type_model then
               List.filter Attribute.applies_to_return attributes
             else []);
        }
      in
      parse_declarator ?agg_id
        (get_function_type ?agg_id return parameters attributes)
        Type.Type_qualifiers.none
        (Option.get (Node.child_by_field_name node "declarator"))
  | "block_declarator" ->
      let qualifiers = parse_type_qualifiers node
      and block_type = get_block_type type_model type_qualifiers in
      begin match Node.child_by_field_name node "declarator" with
      | Some decl_node ->
          let decl_qualifiers = parse_type_qualifiers decl_node in
          parse_declarator ?agg_id block_type decl_qualifiers decl_node
      | None -> (None, block_type, qualifiers)
      end
  | "abstract_block_declarator" ->
      let qualifiers = parse_type_qualifiers node
      and block_type = get_block_type type_model type_qualifiers in
      (None, block_type, qualifiers)
  | "array_declarator" ->
      let size = parse_array_size (Node.child_by_field_name node "size") in
      let name, decl, type_qualifiers =
        parse_declarator ?agg_id type_model type_qualifiers
          (Option.get (Node.child_by_field_name node "declarator"))
      in
      (name, get_array_type decl size, type_qualifiers)
  | "abstract_array_declarator" ->
      let size = parse_array_size (Node.child_by_field_name node "size") in
      (None, get_array_type type_model size, type_qualifiers)
  | _ ->
      log_err __FUNCTION__ "not implemented: %s (%s)"
        (Node.text (Node.parent node))
        (Node.string (Node.parent node))

and make_function_parameter i node attributes =
  Logs.debug (fun m ->
      m "%s: node %S %s typ:%s" __FUNCTION__ (Node.text node) (Node.string node)
        (Node.typ node));
  let applicable_attributes =
    List.filter (Attribute.applies_to_parameter i) attributes
  and type_qualifiers = parse_type_qualifiers node
  and type_model =
    match Node.child_by_field_name node "type" with
    | Some n -> parse_type n
    | None when Node.typ node = "variadic_parameter" ->
        get_type_by_identifier "..."
    | None ->
        log_err __FUNCTION__ "Unsupported function parameter type: %s %s"
          (Node.text (Node.parent node))
          (Node.string (Node.parent node))
  in
  match Node.child_by_field_name node "declarator" with
  | Some declarator ->
      let name, decl, type_qualifiers =
        parse_declarator type_model type_qualifiers declarator
      in
      Logs.debug (fun m ->
          m "function parameter declarator %s decl %a name %a"
            (Node.string declarator) Type.pp decl
            Format.(pp_print_option pp_print_string)
            name);

      let name =
        match name with
        | Some name -> name
        | None ->
            Logs.debug (fun m ->
                m "Unnamed parameter %s decl=%a" (Node.string declarator)
                  Type.pp decl);
            "param_" ^ string_of_int i
      and decl =
        match decl with
        | Array a -> decay_array_to_pointer a type_qualifiers
        | _ -> decl
      in
      {
        id = get_id decl;
        name;
        qualifiers = type_qualifiers;
        attributes = (if is_pointer decl then applicable_attributes else []);
      }
  | None when Node.typ node = "variadic_parameter" ->
      {
        id = get_id type_model;
        name = "vararg";
        qualifiers = type_qualifiers;
        attributes = [];
      }
  | None
    when Node.typ node = "parameter_declaration"
         && get_id type_model = get_id (get_type_by_identifier "void") ->
      {
        id = get_id type_model;
        name = "()";
        qualifiers = type_qualifiers;
        attributes = [];
      }
  | None ->
      {
        id = get_id type_model;
        name = "param_" ^ string_of_int i;
        qualifiers = type_qualifiers;
        attributes =
          (if is_pointer type_model then applicable_attributes else []);
      }

and parse_array_size node =
  match node with
  | None -> None
  | Some node ->
      begin match Expression.parse_number_literal (Node.text node) with
      | exception Failure _ -> Some 0
      | Integer i -> i.value
      | Identifier _ -> Some 0
      | err -> log_err __FUNCTION__ "Invalid array size %a" Expression.pp err
      end

let declare_enum (enum : Type.enum_type) =
  if Option.is_some enum.tag then
    perform
      (Add_declaration
         (Declaration.Enum
            {
              tag = Option.get enum.tag;
              type_id = enum.id;
              qualifiers = Type.Type_qualifiers.none;
              attributes = [];
              filename = perform Get_filename;
            }))

let declare_struct (agg : Type.aggregate_type) =
  if Option.is_some agg.tag then
    perform
      (Add_declaration
         (Declaration.Struct
            {
              tag = Option.get agg.tag;
              type_id = agg.id;
              qualifiers = Type.Type_qualifiers.none;
              attributes = [];
              filename = perform Get_filename;
            }))

let declare_union (agg : Type.aggregate_type) =
  if Option.is_some agg.tag then
    perform
      (Add_declaration
         (Declaration.Union
            {
              tag = Option.get agg.tag;
              type_id = agg.id;
              qualifiers = Type.Type_qualifiers.none;
              attributes = [];
              filename = perform Get_filename;
            }))

type parse_state = {
  filename : string;
  declarations : Declaration.map;
  types : (int * Type.t) list;
  next_type_id : int;
}

let parse root =
  let rec parse_nodes nodes =
    match Seq.uncons nodes with
    | None -> perform Parse_end
    | Some (node, nodes) ->
        Logs.debug (fun m -> m "Parsing %s %s" (Node.typ node) (Node.text node));
        begin match Node.typ node with
        | s when s = "preproc_call" ->
            Option.iter
              (fun (fn, _line) -> perform (Set_filename fn))
              (Cpp.parse_cpp_call node)
        | s when s = "comment" -> ()
        | s when s = "type_definition" -> parse_typedef node
        | s when s = "declaration" -> parse_declaration node
        | s when s = "enum_specifier" ->
            let enum = parse_enum_specifier node in
            declare_enum enum
        | s when s = "struct_specifier" ->
            let s = parse_aggregate_specifier "struct" node in
            declare_struct s
        | s when s = "union_specifier" ->
            let u = parse_aggregate_specifier "union" node in
            declare_union u
        | s when s = "function_definition" -> parse_function_declaration node
        | s when s = "preproc_def" -> parse_macro node
        | s when s = "preproc_function_def" ->
            Logs.debug (fun m -> m "Ignoring fn macro %s" (Node.text node))
        | s when s = "expression_statement" ->
            Logs.err (fun m -> m "Ignoring expression %s\n" (Node.text node))
        | _ ->
            Logs.err (fun m ->
                m "SOMETHING ELSE %s %S\n" (Node.string node)
                  (Node.text (Node.parent node)));
            exit 1
        end;
        parse_nodes nodes
  in
  let run initial_state f data =
    let k = fiber (fun () -> f data) in

    let rec handle : type a r. parse_state -> (a, r) continuation -> a -> r =
     fun state k v ->
      continue_with k v
        {
          retc = Fun.id;
          exnc = raise;
          effc =
            (fun (type b) (eff : b Effect.t) ->
              match eff with
              | Parse_end ->
                  Some
                    (fun (k : (b, _) continuation) ->
                      handle state k
                        (Type.Map.of_list state.types, state.declarations))
              | Get_filename ->
                  Some
                    (fun (k : (b, _) continuation) ->
                      handle state k state.filename)
              | Set_filename filename ->
                  Some
                    (fun (k : (b, _) continuation) ->
                      handle { state with filename } k ())
              | Get_id ->
                  Some
                    (fun (k : (b, _) continuation) ->
                      handle
                        { state with next_type_id = state.next_type_id + 1 }
                        k (state.next_type_id + 1))
              | Get_type pred ->
                  Some
                    (fun (k : (b, _) continuation) ->
                      handle state k
                        (Option.map snd
                           (List.find_opt (fun (_k, v) -> pred v) state.types)))
              | Add_type t ->
                  Some
                    (fun (k : (b, _) continuation) ->
                      let type_id = get_id t in
                      handle
                        {
                          state with
                          types =
                            (type_id, t)
                            :: List.filter
                                 (fun (id, _) -> id <> type_id)
                                 state.types;
                        }
                        k ())
              | Add_declaration t ->
                  Some
                    (fun (k : (b, _) continuation) ->
                      let name =
                        match t with
                        | Function { name; _ }
                        | Typedef { name; _ }
                        | Variable { name; _ }
                        | Macro { name; _ } ->
                            name
                        | Enum { tag; _ } -> "enum_" ^ tag
                        | Struct { tag; _ } -> "struct_" ^ tag
                        | Union { tag; _ } -> "union_" ^ tag
                      in
                      handle
                        {
                          state with
                          declarations =
                            Declaration.Map.update name
                              (fun _old -> Some t)
                              state.declarations;
                        }
                        k ())
              | _ -> None);
        }
    in
    handle initial_state k ()
  in
  let initial =
    {
      filename = "<stdin>";
      declarations = Declaration.Map.empty;
      types = [];
      next_type_id = 0;
    }
  in
  run initial parse_nodes (Node.named_children root)
