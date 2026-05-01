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
      (echo "-Ltest/function/lib\n")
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
  (name function_example)
  (package bindomando)
  (libraries ctypes-foreign integers bindomando.bindomando_types   lwt lwt.unix)
  (flags (:standard -w -32 -w -11))
  (ctypes
  (external_library_name libfunction_example)
  (build_flags_resolver 
    (vendored
      (c_flags :standard (:include c_flags.sexp)
      -I ../../../test/function/lib
      )
      (c_library_flags :standard
        (:include ld_flags.sexp)
        -lfunction_example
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
     (concurrency lwt_preemptive)
     (errno_policy return_errno)
     (instance Functions_lwt_preemptive_return_errno)
   (functor Function_description_lwt_preemptive_return_errno))
   (function_description
     (concurrency lwt_preemptive)
     (errno_policy ignore_errno)
     (instance Functions_lwt_preemptive_ignore_errno)
   (functor Function_description_lwt_preemptive_ignore_errno))
   (function_description
     (concurrency lwt_jobs)
     (errno_policy return_errno)
     (instance Functions_lwt_jobs_return_errno)
   (functor Function_description_lwt_jobs_return_errno))
   (function_description
     (concurrency lwt_jobs)
     (errno_policy ignore_errno)
     (instance Functions_lwt_jobs_ignore_errno)
   (functor Function_description_lwt_jobs_ignore_errno))
   (function_description
     (concurrency sequential)
     (errno_policy return_errno)
     (instance Functions_sequential_return_errno)
   (functor Function_description_sequential_return_errno))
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
      ../../../test/function/lib)
    (language c)
    (names stubs)
    (flags :standard 
      (:include c_flags.sexp)

    )
  )
)