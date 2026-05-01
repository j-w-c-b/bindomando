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
      (echo "-Ltest/struct/lib\n")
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
  (name struct_example)
  (package bindomando)
  (libraries ctypes-foreign integers bindomando.bindomando_types  )
  (flags (:standard -w -32 -w -11))
  (ctypes
  (external_library_name libstruct_example)
  (build_flags_resolver 
    (vendored
      (c_flags :standard (:include c_flags.sexp)
      -I ../../../test/struct/lib
      )
      (c_library_flags :standard
        (:include ld_flags.sexp)
        -lstruct_example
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
      ../../../test/struct/lib)
    (language c)
    (names stubs)
    (flags :standard 
      (:include c_flags.sexp)

    )
  )
)