(rule
 (targets c_flags.sexp)
 (action
  (with-stdout-to
   %{targets}
   (progn
    (echo "(")
    (echo ")")))))

(rule
 (targets ld_flags.sexp)
 (action
  (with-stdout-to
   %{targets}
   (progn
    (echo "(")
      (echo "-L%{workspace_root}/default/vendored\n")
      (echo "-Lvendored\n")
    (echo "-I")
    (run "ocamlfind" "printconf" "stdlib")
    (echo ")")))))

(rule
 (targets lib_flags.sexp)
 (action
  (with-stdout-to
   %{targets}
   (progn
    (echo "(")(echo "-I")
    (run "ocamlfind" "printconf" "stdlib")
    (echo ")")))))

(library
  (name treesitter_sys)
  (package bindomando)
  (libraries ctypes-foreign integers  )
  (flags (:standard -w -32 -w -11))
  (ctypes
  (external_library_name libtree-sitter)
  (build_flags_resolver 
    (vendored
      (c_flags :standard (:include c_flags.sexp)
      -I %{workspace_root}/vendored/include
      )
      (c_library_flags :standard
        (:include ld_flags.sexp)
        -ltree-sitter
        (:include lib_flags.sexp)
      )
    )
  )
  (headers
   (preamble %{read:preamble.h}))
  (type_description
   (instance Types)
   (functor Type_description))
   (function_description
     (concurrency unlocked)
     (errno_policy ignore_errno)
     (instance Functions_unlocked_ignore_errno)
   (functor Function_description_unlocked_ignore_errno))
   (function_description
     (concurrency sequential)
     (errno_policy ignore_errno)
     (instance Functions_sequential_ignore_errno)
   (functor Function_description_sequential_ignore_errno))
  (function_description
     (instance Constants)
   (functor Constants_description)
  )
  (generated_types Types_generated)
  (generated_entry_point Bindomando_C))
   (foreign_stubs
   (include_dirs
      %{workspace_root}/vendored/include)
    (language c)
    (names stubs)
    (flags :standard 
      (:include c_flags.sexp)

    )
  )
)