(external_library tree-sitter)
(generate_include_dirs "%{build_dir}/%{context_name}/vendored/include")
(include_dirs "%{workspace_root}/vendored/include")
(input "#include <tree_sitter/api.h>")
(lib_dirs "%{workspace_root}/%{context_name}/vendored"
          vendored)
(log_level app)
(macro_types (TREE_SITTER_LANGUAGE_VERSION int)
             (TREE_SITTER_MIN_COMPATIBLE_LANGUAGE_VERSION int))
(match_headers tree_sitter)
(unlocked ts_parser_parse_string
          ts_parser_parse)
(module treesitter_sys)
(package bindomando)
(skip_declarations "^.*_wasm\\(_.*\\)?$"
                   "^TSWasm\\(_.*\\)$")
(skip_types TSWasmErrorKind
            TSWasmError)
