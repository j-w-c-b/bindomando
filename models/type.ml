module Type_qualifiers = struct
  type t = {
    volatile : bool;
    const : bool;
    restrict : bool;
    atomic : bool;
    nonnull : bool;
    nullable : bool;
    noreturn : bool;
  }
  [@@deriving show]

  let none =
    {
      volatile = false;
      const = false;
      restrict = false;
      atomic = false;
      nonnull = false;
      nullable = false;
      noreturn = false;
    }
end

type aggregate_field = {
  name : string;
  qualifier : Type_qualifiers.t;
  type_id : int;
  bitfield : int option;
  docs : string option;
}
[@@deriving show]

type type_identifier = {
  name : string;
  id : int;
  filename : string;
}
[@@deriving show]

type enumeration = {
  name : string;
  attributes : Attribute.t list;
  docs : string option;
}
[@@deriving show]

type enum_type = {
  tag : string option;
  id : int;
  enumeration : enumeration list;
  attributes : Attribute.t list;
  filename : string;
  underlying_type_id : int;
  text : string;
  agg_id : int option;
  docs : string option;
}
[@@deriving show]

type aggregate_type = {
  id : int;
  tag : string option;
  fields : aggregate_field list option;
  text : string;
  filename : string;
  docs : string option;
}
[@@deriving show]

type array_type = {
  id : int;
  type_id : int;
  size : int option;
  filename : string;
}
[@@deriving show]

type function_parameter = {
  id : int;
  name : string;
  qualifiers : Type_qualifiers.t;
  attributes : Attribute.t list;
}
[@@deriving show]

type function_return = {
  id : int;
  qualifiers : Type_qualifiers.t;
  attributes : Attribute.t list;
}
[@@deriving show]

type function_type = {
  id : int;
  parameters : function_parameter list;
  return : function_return;
  attributes : Attribute.t list;
  filename : string;
  agg_id : int option;
}
[@@deriving show]

type pointer_type = {
  id : int;
  qualifiers : Type_qualifiers.t;
  type_id : int;
  filename : string;
  agg_id : int option;
}
[@@deriving show]

type typedef = {
  id : int;
  name : string;
  type_id : int;
  qualifiers : Type_qualifiers.t;
  attributes : Attribute.t list;
  filename : string;
  docs : string option;
}
[@@deriving show]

type t =
  | Array of array_type
  | Enum of enum_type
  | Function_block of pointer_type
  | Function_pointer of pointer_type
  | Function_type of function_type
  | Type_identifier of type_identifier
  | Pointer of pointer_type
  | Struct of aggregate_type
  | Typedef of typedef
  | Union of aggregate_type
[@@deriving show]

module Map = Map.Make (Int)

type map = t Map.t

module Int_set = Set.Make (Int)

let type_id = function
  | Array { id; _ }
  | Enum { id; _ }
  | Struct { id; _ }
  | Union { id; _ }
  | Type_identifier { id; _ }
  | Function_block { id; _ }
  | Function_pointer { id; _ }
  | Typedef { id; _ }
  | Pointer { id; _ }
  | Function_type { id; _ } ->
      id

let type_for_name type_name types =
  snd
    (Map.find_first
       (fun id ->
         match Map.find id types with
         | (Typedef { name; _ } | Type_identifier { name; _ })
           when type_name = name ->
             true
         | _ -> false)
       types)

let map_to_depsorted_list types =
  let rec compare_key ?(deps = Int_set.empty) = function
    | Array { id; type_id; _ } -> Int_set.of_list [ id; type_id ]
    | Enum { id; _ }
    | Struct { id; _ }
    | Union { id; _ }
    | Type_identifier { id; _ } ->
        Int_set.add id deps
    | Function_block { id; _ } -> Int_set.empty |> Int_set.add id
    | Function_pointer { id; type_id; _ }
    | Typedef { id; type_id; _ }
    | Pointer { id; type_id; _ } ->
        Int_set.add id (compare_key ~deps (Map.find type_id types))
    | Function_type { id; parameters; _ } ->
        Int_set.add id
          (List.fold_left
             (fun acc (p : function_parameter) ->
               compare_key ~deps:acc (Map.find p.id types))
             deps parameters)
  in
  let rec compare k1 k2 =
    match (k1, k2) with
    | [], [] -> 0
    | _ :: _, [] -> 1
    | [], _ :: _ -> -1
    | id1 :: _, _ :: k2 when List.mem id1 k2 -> -1
    | _ :: k1, id2 :: _ when List.mem id2 k1 -> 1
    | _ :: k1, _ :: k2 -> compare k1 k2
  in
  List.sort
    (fun (_k1, t1) (_k2, t2) ->
      compare
        (Int_set.to_list (compare_key t1))
        (Int_set.to_list (compare_key t2)))
    (Map.to_list types)
