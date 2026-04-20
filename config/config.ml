open Sexplib

type substitution = {
  var : Str.regexp;
  value : string;
}
(** Substitution type for replacing expressions in the configuration file at
    runtime *)

let make_substitution s =
  match String.split_on_char '=' s with
  | [] -> { var = Str.regexp ("%{" ^ s ^ "}"); value = "" }
  | var :: rest ->
      { var = Str.regexp ("%{" ^ var ^ "}"); value = String.concat "=" rest }

type t = {
  input : string;
  preprocessor : string list;
  log_level : Logs.level;
  _catch_exceptions : bool;
  include_dirs : string list;
  generate_include_dirs : string list;
  lib_dirs : string list;
  pkgconfig : string list;
  cflags : string list;
  match_headers : Str.regexp list;
  module_name : string option;
  external_library : string option;
  skip_declarations : Str.regexp list;
  skip_types : Str.regexp list;
  library_dependencies : string list;
  module_dependencies : string list;
  macro_types : (Str.regexp * string) list;
  unlocked : Str.regexp list;
  lwt_jobs : Str.regexp list;
  lwt_preemptive : Str.regexp list;
  return_errno : Str.regexp list;
  public_name : string option;
  package : string option;
  c_stubs : string option;
  ml_stubs : string option;
  extensions : string list;
  template_dir : string option;
  deps : string list;
  substitutions : substitution list;
}

let concurrency_policies config =
  let open Jingoo.Jg_types in
  List.fold_left
    (fun acc (name, p) -> if p <> [] then box_string name :: acc else acc)
    [ box_string "sequential" ]
    [
      ("unlocked", config.unlocked);
      ("lwt_jobs", config.lwt_jobs);
      ("lwt_preemptive", config.lwt_preemptive);
    ]

let errno_policies config =
  let open Jingoo.Jg_types in
  List.fold_left
    (fun acc (name, p) -> if p <> [] then box_string name :: acc else acc)
    [ box_string "ignore_errno" ]
    [ ("return_errno", config.return_errno) ]

let interpolate_substitutions substitutions s =
  let v =
    List.fold_left
      (fun acc { var; value } -> Str.global_replace var value acc)
      s substitutions
  in
  Logs.app (fun m -> m "Interpolated %s to %s" s v);
  v

let to_jingoo t =
  let open Jingoo.Jg_types in
  Tobj
    [
      ("input", Tstr t.input);
      ("preprocessor", Tlist (List.map box_string t.preprocessor));
      ("log_level", Tstr (Logs.level_to_string (Some t.log_level)));
      ("_catch_exceptions", Tbool t._catch_exceptions);
      ("pkgconfig", Tlist (List.map box_string t.pkgconfig));
      ("include_dirs", Tlist (List.map box_string t.include_dirs));
      ("lib_dirs", Tlist (List.map box_string t.lib_dirs));
      ("cflags", Tlist (List.map box_string t.cflags));
      ( "module_name",
        Option.fold ~none:(Tstr "bindings") ~some:box_string t.module_name );
      ( "external_library",
        Option.fold ~none:Tnull ~some:box_string t.external_library );
      ("public_name", Option.fold ~none:Tnull ~some:box_string t.public_name);
      ("package", Option.fold ~none:Tnull ~some:box_string t.package);
      ("c_stubs", Option.fold ~none:Tnull ~some:box_string t.c_stubs);
      ("ml_stubs", Option.fold ~none:Tnull ~some:box_string t.ml_stubs);
      ("concurrency_policies", Tlist (concurrency_policies t));
      ("errno_policies", Tlist (errno_policies t));
      ("extensions", Tlist (List.map box_string t.extensions));
      ( "library_dependencies",
        Tlist (List.map box_string t.library_dependencies) );
      ("module_dependencies", Tlist (List.map box_string t.module_dependencies));
      ("deps", Tlist (List.map box_string t.deps));
    ]

let _none =
  {
    input = "";
    preprocessor = [ "cc"; "-dD"; "-E"; "-DBINDOMANDO"; "-C"; "-" ];
    log_level = Logs.App;
    _catch_exceptions = true;
    include_dirs = [];
    generate_include_dirs = [];
    lib_dirs = [];
    pkgconfig = [];
    cflags = [];
    match_headers = [];
    module_name = None;
    external_library = None;
    skip_declarations = [];
    skip_types = [];
    library_dependencies = [];
    module_dependencies = [];
    macro_types = [];
    public_name = None;
    package = None;
    c_stubs = None;
    ml_stubs = None;
    unlocked = [];
    lwt_jobs = [];
    lwt_preemptive = [];
    return_errno = [];
    extensions = [];
    template_dir = None;
    deps = [];
    substitutions = [];
  }

let rec _parse_string_list = function
  | [] -> []
  | Sexp.Atom x :: xs -> x :: _parse_string_list xs
  | _ -> failwith "Invalid string list"

let rec _parse_str_map_list = function
  | [] -> []
  | Sexp.List [ Atom key; Atom value ] :: rest ->
      (Str.regexp ("^" ^ key ^ "$"), value) :: _parse_str_map_list rest
  | _ -> failwith "Invalid string map list"

let make filename substitutions =
  let open Sexp in
  let substitutions = List.map make_substitution substitutions in
  let interpolate = interpolate_substitutions substitutions in
  let interpolate_list = List.map interpolate in
  let interpolate_atom_list =
    List.map (function
      | Sexp.List [ Atom key; Atom value ] ->
          Sexp.List [ Atom (interpolate key); Atom (interpolate value) ]
      | _ -> failwith "Invalid string map list")
  in

  List.fold_left
    (fun config exp ->
      match exp with
      | List [ Atom "input"; Atom input ] ->
          { config with input = interpolate input }
      | List (Atom "preprocessor" :: rest) ->
          {
            config with
            preprocessor = interpolate_list (_parse_string_list rest);
          }
      | List [ Atom "log_level"; Atom log_level_string ]
        when Result.is_ok (Logs.level_of_string (interpolate log_level_string))
        ->
          let log_level =
            Logs.level_of_string log_level_string |> Result.get_ok |> Option.get
          in
          { config with log_level }
      | List [ Atom "_catch_exceptions"; _catch_exceptions ] ->
          {
            config with
            _catch_exceptions = Conv.bool_of_sexp _catch_exceptions;
          }
      | List (Atom "include_dirs" :: rest) ->
          {
            config with
            include_dirs = interpolate_list (_parse_string_list rest);
          }
      | List (Atom "generate_include_dirs" :: rest) ->
          {
            config with
            generate_include_dirs = interpolate_list (_parse_string_list rest);
          }
      | List (Atom "lib_dirs" :: rest) ->
          { config with lib_dirs = interpolate_list (_parse_string_list rest) }
      | List (Atom "pkgconfig" :: rest) ->
          { config with pkgconfig = interpolate_list (_parse_string_list rest) }
      | List (Atom "cflags" :: rest) ->
          { config with cflags = interpolate_list (_parse_string_list rest) }
      | List (Atom "match_headers" :: rest) ->
          {
            config with
            match_headers =
              List.map Str.regexp (interpolate_list (_parse_string_list rest));
          }
      | List [ Atom "module"; Atom module_name ] ->
          { config with module_name = Some (interpolate module_name) }
      | List [ Atom "external_library"; Atom external_library ] ->
          { config with external_library = Some (interpolate external_library) }
      | List (Atom "skip_declarations" :: rest) ->
          {
            config with
            skip_declarations =
              List.map Str.regexp (interpolate_list (_parse_string_list rest));
          }
      | List (Atom "skip_types" :: rest) ->
          {
            config with
            skip_types =
              List.map Str.regexp (interpolate_list (_parse_string_list rest));
          }
      | List (Atom "library_dependencies" :: rest) ->
          {
            config with
            library_dependencies = interpolate_list (_parse_string_list rest);
          }
      | List (Atom "module_dependencies" :: rest) ->
          {
            config with
            module_dependencies = interpolate_list (_parse_string_list rest);
          }
      | List (Atom "macro_types" :: rest) ->
          {
            config with
            macro_types = _parse_str_map_list (interpolate_atom_list rest);
          }
      | List (Atom "unlocked" :: rest) ->
          {
            config with
            unlocked =
              List.map Str.regexp (interpolate_list (_parse_string_list rest));
          }
      | List (Atom "lwt_jobs" :: rest) ->
          {
            config with
            lwt_jobs =
              List.map Str.regexp (interpolate_list (_parse_string_list rest));
          }
      | List (Atom "lwt_preemptive" :: rest) ->
          {
            config with
            lwt_preemptive =
              List.map Str.regexp (interpolate_list (_parse_string_list rest));
          }
      | List (Atom "return_errno" :: rest) ->
          {
            config with
            return_errno =
              List.map Str.regexp (interpolate_list (_parse_string_list rest));
          }
      | List [ Atom "public_name"; Atom public_name ] ->
          { config with public_name = Some (interpolate public_name) }
      | List [ Atom "package"; Atom package ] ->
          { config with package = Some (interpolate package) }
      | List [ Atom "_c_stubs"; Atom stubs ] ->
          { config with c_stubs = Some (interpolate stubs) }
      | List [ Atom "_ml_stubs"; Atom stubs ] ->
          { config with ml_stubs = Some (interpolate stubs) }
      | List (Atom "extensions" :: rest) ->
          {
            config with
            extensions = interpolate_list (_parse_string_list rest);
          }
      | List [ Atom "template_dir"; Sexp.Atom template_dir ] ->
          { config with template_dir = Some (interpolate template_dir) }
      | List (Atom "deps" :: rest) ->
          { config with deps = interpolate_list (_parse_string_list rest) }
      | s -> Format.kasprintf failwith "%a" Sexp.pp_hum s)
    { _none with substitutions }
    (Sexp.load_sexps filename)
