open Treesitter
open Tree_sitter_c

type params = {
  config : string;
  out_dir : string option;
  templates : string list;
  defines : string list;
  template_path : string list;
}

let template_path = Sites.Sites.templates
let keep_alive p = ignore (Sys.opaque_identity p)

let default_templates =
  [
    "models.json.jingoo";
    "stubs.c.jingoo";
    "stubs.ml.jingoo";
    "type_description.ml.jingoo";
    "preamble.h.jingoo";
    "function_description.ml.jingoo";
    "dune.inc.jingoo";
    "bindings.ml.jingoo";
    "bindings.mli.jingoo";
    "constants_description.ml.jingoo";
  ]

let process params (config : Config.t) data =
  let open Jingoo.Jg_types in
  let c_language = C.Functions.tree_sitter_c () in
  let parser =
    match Parser.make () with
    | Some parser -> ref parser
    | None -> failwith "Parser ABI mismatch"
  in
  Parser.set_language parser c_language;
  let c_source = data in

  let tree =
    match Parser.(parse_string !parser c_source) with
    | Some tree -> tree
    | None -> failwith "Parsing error"
  in
  let root = Tree.root_node tree in
  let types, declarations = Models.Parse.parse root in
  let template_env = Templates.make_environment types declarations config in
  let env =
    { std_env with template_dirs = params.template_path; autoescape = false }
  in
  let output_dir =
    match config.module_name with
    | Some output_dir ->
        Option.fold ~none:output_dir ~some:Fun.id params.out_dir
    | None -> Option.fold ~none:"bindings" ~some:Fun.id params.out_dir
  in
  begin try
    Unix.stat output_dir |> ignore;
    Logs.debug (fun m -> m "output dir %s exists" output_dir)
  with Unix.Unix_error _ -> Unix.(mkdir output_dir 0o755)
  end;
  List.iter
    (fun template ->
      Logs.info (fun m -> m "Processing template %s" template);
      let concurrency_policies =
        if template = "function_description.ml.jingoo" then
          "sequential"
          :: List.map
               (fun (suffix, _) -> suffix)
               (List.filter
                  (fun (_, matches) -> matches <> [])
                  [
                    ("unlocked", config.unlocked);
                    ("lwt_jobs", config.lwt_jobs);
                    ("lwt_preemptive", config.lwt_preemptive);
                  ])
        else [ "" ]
      in
      let errno_policies =
        if template = "function_description.ml.jingoo" then
          "ignore_errno"
          :: List.map
               (fun (suffix, _) -> suffix)
               (List.filter
                  (fun (_, matches) -> matches <> [])
                  [ ("return_errno", config.return_errno) ])
        else [ "" ]
      in

      let output_template concurrency_policy errno_policy =
        let models = function
          | "template" -> Tstr template
          | "concurrency_policy" -> Tstr concurrency_policy
          | "errno_policy" -> Tstr errno_policy
          | "format" ->
              Tfun
                (fun ?kwargs t ->
                  ignore kwargs;
                  Format.kasprintf box_string "%a"
                    Templates.Jingoo_utils.pp_print_jingoo t)
          | key ->
              begin match template_env with
              | Tobj l -> List.assoc key l
              | _ -> Format.kasprintf failwith "%s: fixme: %s" __FUNCTION__ key
              end
        in
        let output_name =
          match (template, concurrency_policy, errno_policy) with
          | template, _, _ when template = "bindings.ml.jingoo" ->
              begin match config.module_name with
              | None -> "bindings.ml"
              | Some name -> String.lowercase_ascii name ^ ".ml"
              end
          | template, _, _ when template = "bindings.mli.jingoo" ->
              begin match config.module_name with
              | None -> "bindings.mli"
              | Some name -> String.lowercase_ascii name ^ ".mli"
              end
          | template, "", "" -> Filename.remove_extension template
          | template, _, _ ->
              let base_name = Filename.remove_extension template in
              Format.sprintf "%s_%s_%s%s"
                (Filename.remove_extension base_name)
                concurrency_policy errno_policy
                (Filename.extension base_name)
        in
        let output_path = Filename.concat output_dir output_name in

        begin try Unix.rename output_path (output_path ^ "~")
        with Unix.Unix_error _ -> ()
        end;

        let output_data = Jingoo.Jg_template2.from_file ~models ~env template in
        if output_data <> "" then (
          Logs.app (fun m -> m "Generating %s" output_path);
          Out_channel.with_open_text output_path (fun oc ->
              Out_channel.output_string oc output_data))
        else
          try Unix.unlink output_path
          with Unix.Unix_error (e, fn, arg) ->
            Logs.debug (fun m -> m "%s: %s: %s" fn (Unix.error_message e) arg)
      in
      List.iter
        (fun errno_policy ->
          List.iter
            (fun concurrency_policy ->
              output_template concurrency_policy errno_policy)
            concurrency_policies)
        errno_policies)
    params.templates;

  keep_alive (root, tree, parser, types)

let cpp_command_line (config : Config.t) =
  let cpp = config.preprocessor in

  let pkg_config_params =
    match config.pkgconfig with
    | [] -> []
    | args ->
        let cmd = Array.of_list ([ "pkg-config"; "--cflags-only-I" ] @ args) in
        let ch = Unix.open_process_args_in cmd.(0) cmd in
        let params =
          In_channel.input_all ch
          |> String.trim
          |> Str.split (Str.regexp {|[ 	]+|})
        in
        In_channel.close_noerr ch;
        params
  in
  let includes = List.map (fun p -> "-I" ^ p) config.generate_include_dirs in
  Array.of_list (cpp @ config.cflags @ pkg_config_params @ includes)

let handle params =
  let config =
    try Config.make params.config params.defines
    with Sys_error e ->
      Format.eprintf "Error parsing %s\n" e;
      exit 1
  in
  if Option.is_none config.external_library && List.is_empty config.pkgconfig
  then (
    Format.eprintf
      "Invalid configuration: missing required binding for \
       \"external_library\" or \"pkgconfig\"\n";
    exit 1);

  let pre_input =
    {|
#ifdef __clang__

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wbuiltin-macro-redefined"
#define __has_c_attribute(...) 1
#pragma clang diagnostic pop

#endif
    |}
  and input = config.input in
  Logs.set_reporter (Logs_fmt.reporter ());
  Logs.set_level (Some config.log_level);

  Logs.debug (fun m ->
      m "Template path = %a"
        Format.(pp_print_list ~pp_sep:pp_print_space pp_print_string)
        template_path);

  Fmt_tty.setup_std_outputs ();
  let cmdline = cpp_command_line config in
  Logs.info (fun m ->
      m "Executing %a"
        Format.(pp_print_list ~pp_sep:pp_print_space pp_print_string)
        (Array.to_list cmdline));
  let outp, inp = Unix.open_process_args cmdline.(0) cmdline in
  Out_channel.output_string inp pre_input;
  Out_channel.output_string inp input;
  Out_channel.close_noerr inp;
  let data = In_channel.input_all outp in
  In_channel.close_noerr outp;

  if config._catch_exceptions then
    try process params config data with Failure f -> Format.eprintf "%s\n" f
  else process params config data

open Cmdliner
open Cmdliner.Term.Syntax

let config =
  let doc = "Path to configuration file" in
  Arg.(required & pos 0 (some string) None & info [] ~doc ~docv:"CONFIG.SEXP")

let template_path =
  let doc = "Path to templates" in
  Arg.(value & opt_all string template_path & info ~doc ~docv:"PATH" [ "p" ])

let out_dir =
  let doc = "Output directory" in
  Arg.(value & opt (some' string) None & info ~doc ~docv:"path" [ "o" ])

let defines =
  let doc = "Define substitutions to interpolate into the configuration file" in
  Arg.(value & opt_all string [] & info ~doc ~docv:"NAME=VALUE" [ "d" ])

let templates =
  let doc = "Templates to process" in
  Arg.(
    value
    & opt_all string default_templates
    & info ~doc ~docv:"TEMPLATE" [ "t" ])

let cmd =
  let doc = "Generate OCaml bindings for C code" in
  Cmd.v (Cmd.info ~version:Version.bindomando_version "bindomando" ~doc)
  @@
  let+ config = config
  and+ templates = templates
  and+ out_dir = out_dir
  and+ defines = defines
  and+ template_path = template_path in
  handle { config; out_dir; template_path; defines; templates }

let () = exit (Cmd.eval cmd)
