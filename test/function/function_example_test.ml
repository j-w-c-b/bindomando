open Function_example

let test_simple_fn () =
  let res = simple_fn () in
  Alcotest.(check int) "simple_fn" 0 res

let test_simple_fn_no_explicit_void () =
  let res = simple_fn_no_explicit_void () in
  Alcotest.(check int) "simple_fn_no_explicit_void" 0 res

let test_fn_with_unnamed_arg () =
  let res = fn_with_unnamed_arg 1 in
  Alcotest.(check int) "fn_with_unnamed_arg" 2 res

let test_fn_with_named_arg () =
  let res = fn_with_named_arg 1 in
  Alcotest.(check int) "fn_with_named_arg" 3 res

let test_fn_with_qualified_arg () =
  let res = fn_with_qualified_arg 3 in
  Alcotest.(check int) "fn_with_qualified_arg" 6 res

let test_fn_with_pointer_arg () =
  let p = Ctypes.(allocate int 1) in
  let res = fn_with_pointer_arg p in
  Alcotest.(check int) "fn_with_pointer_arg" 5 res

let test_fn_with_fn_pointer_arg () =
  let fn = Function_fn_with_fn_pointer_arg.Fn.Ptr.of_fun (fun i -> i + 42) in
  let fnptr =
    Ctypes.coerce Function_fn_with_fn_pointer_arg.Fn.Ptr.t
      Function_fn_with_fn_pointer_arg.Fn.t fn
  in
  let res =
    Fun.protect
      ~finally:(fun () -> Function_fn_with_fn_pointer_arg.Fn.Ptr.free fn)
      (fun () -> fn_with_fn_pointer_arg fnptr)
  in
  Alcotest.(check int) "fn_with_fn_pointer_arg" res 42

let test_fn_with_string () =
  Alcotest.(check int) "fn_with_string" 5 (fn_with_string (Some "hello"));
  Alcotest.(check int) "fn_with_string" 0 (fn_with_string None)

let test_fn_setting_errno () =
  let _res, errno = fn_setting_errno () in
  Alcotest.(check int) "fn_setting_errno" errno 1

let test_fn_lwt_preemptive () =
  let res = Lwt_main.run (fn_lwt_preemptive ()) in
  Alcotest.(check int) "fn_lwt_preemptive" res 9

let test_fn_lwt_preemptive_setting_errno () =
  let res, errno = Lwt_main.run (fn_lwt_preemptive_setting_errno ()) in
  Alcotest.(check int) "fn_lwt_preemptive_setting_errno" res 10;
  Alcotest.(check int) "fn_lwt_preemptive_setting_errno" 2 errno

let test_fn_lwt_job () =
  let res = Lwt_main.run (fn_lwt_job ()) in
  Alcotest.(check int) "fn_lwt_job" res 11

let test_fn_lwt_job_setting_errno () =
  let res, errno = Lwt_main.run (fn_lwt_job_setting_errno ()) in
  Alcotest.(check int) "fn_lwt_job_setting_errno" res 12;
  Alcotest.(check int) "fn_lwt_job_setting_errno" errno 3

let test_fn_variadic_print_format () =
  let res = fn_variadic_print_format "Hello %d %B" 42 true in
  let ocaml_res = Format.kasprintf String.length "Hello %d %B" 42 true in
  Alcotest.(check int) "fn_variadic_print_format" res ocaml_res

let test_fn_lwt_job_variadic_print_format () =
  let res =
    Lwt_main.run (fn_lwt_job_variadic_print_format "Hello %d %B" 42 true)
  in
  let ocaml_res = Format.kasprintf String.length "Hello %d %B" 42 true in
  Alcotest.(check int) "fn_lwt_job_variadic_print_format" res ocaml_res

let test_fn_lwt_preemptive_variadic_print_format () =
  let res =
    Lwt_main.run (fn_lwt_preemptive_variadic_print_format "Hello %d %B" 42 true)
  in
  let ocaml_res = Format.kasprintf String.length "Hello %d %B" 42 true in
  Alcotest.(check int) "fn_lwt_preemptive_variadic_print_format" res ocaml_res

let test_fn_variadic_print_format_setting_errno () =
  let res, errno =
    fn_variadic_print_format_setting_errno "Hello %d %B" 42 true
  in
  let ocaml_res = Format.kasprintf String.length "Hello %d %B" 42 true in
  Alcotest.(check int) "fn_variadic_print_format_setting_errno" res ocaml_res;
  Alcotest.(check int) "fn_variadic_print_format_setting_errno" 4 errno

let test_fn_lwt_job_variadic_print_format_setting_errno () =
  let res, errno =
    Lwt_main.run
      (fn_lwt_job_variadic_print_format_setting_errno "Hello %d %B" 42 true)
  in
  let ocaml_res = Format.kasprintf String.length "Hello %d %B" 42 true in
  Alcotest.(check int)
    "fn_lwt_job_variadic_print_format_setting_errno " res ocaml_res;
  Alcotest.(check int) "fn_lwt_job_variadic_print_format_setting_errno" 5 errno

let test_fn_lwt_preemptive_variadic_print_format_setting_errno () =
  let res, errno =
    Lwt_main.run
      (fn_lwt_preemptive_variadic_print_format_setting_errno "Hello %d %B" 42
         true)
  in
  let ocaml_res = Format.kasprintf String.length "Hello %d %B" 42 true in
  Alcotest.(check int)
    "fn_lwt_preemptive_variadic_print_format_setting_errno" res ocaml_res;
  Alcotest.(check int)
    "fn_lwt_preemptive_variadic_print_format_setting_errno" 6 errno

let test_fn_with_enum_flag () =
  let res0 = fn_with_enum_flag []
  and res1 = fn_with_enum_flag [ E1 ]
  and res2 = fn_with_enum_flag [ E2 ]
  and res3 = fn_with_enum_flag [ E1; E2 ] in
  Alcotest.(check int) "test_fn_with_enum_flag []" 0 res0;
  Alcotest.(check int) "test_fn_with_enum_flag [E1]" (Int64.to_int e1) res1;
  Alcotest.(check int) "test_fn_with_enum_flag [E2]" (Int64.to_int e2) res2;
  Alcotest.(check int)
    "test_fn_with_enum_flag [E1; E2]"
    Int64.(to_int (logor e1 e2))
    res3

let test_fn_with_enum_flag_setting_errno () =
  let res0, errno0 = fn_with_enum_flag_setting_errno []
  and res1, errno1 = fn_with_enum_flag_setting_errno [ E1 ]
  and res2, errno2 = fn_with_enum_flag_setting_errno [ E2 ]
  and res3, errno3 = fn_with_enum_flag_setting_errno [ E1; E2 ] in
  Alcotest.(check int) "test_fn_with_enum_flag_setting_errno []" 0 res0;
  Alcotest.(check int) "test_fn_with_enum_flag_setting_errno []" 6 errno0;
  Alcotest.(check int)
    "test_fn_with_enum_flag_setting_errno [E1]" (Int64.to_int e1) res1;
  Alcotest.(check int) "test_fn_with_enum_flag_setting_errno [E1]" 6 errno1;
  Alcotest.(check int)
    "test_fn_with_enum_flag_setting_errno [E2]" (Int64.to_int e2) res2;
  Alcotest.(check int) "test_fn_with_enum_flag_setting_errno [E2]" 6 errno2;
  Alcotest.(check int)
    "test_fn_with_enum_flag [E1; E2]"
    Int64.(to_int (logor e1 e2))
    res3;
  Alcotest.(check int) "test_fn_with_enum_flag_setting_errno [E1; E2]" 6 errno3

let enum_flag_list =
  let open Flag.Variants in
  let compare (a : t) (b : t) =
    match (a, b) with E1, E1 | E2, E2 -> 0 | E1, E2 -> -1 | E2, E1 -> 1
  in
  let pp (f : Format.formatter) (l : t list) =
    Format.fprintf f "[%s]"
      (String.concat "; "
         (List.map (function E1 -> "E1" | E2 -> "E2") (List.sort compare l)))
  in
  let equals (a : t list) (b : t list) =
    let module T_set = Set.Make (struct
      type nonrec t = t

      let compare = compare
    end) in
    let aset = T_set.of_list a and bset = T_set.of_list b in
    T_set.equal aset bset
  in
  Alcotest.testable pp equals

let test_fn_returning_enum_flag () =
  let res0 = fn_returning_enum_flag []
  and res1 = fn_returning_enum_flag [ E1 ]
  and res2 = fn_returning_enum_flag [ E2 ]
  and res3 = fn_returning_enum_flag [ E1; E2 ] in
  Alcotest.(check enum_flag_list) "test_fn_returniung_enum_flag []" [] res0;
  Alcotest.(check enum_flag_list)
    "test_fn_returniung_enum_flag [E1]" [ E1 ] res1;
  Alcotest.(check enum_flag_list)
    "test_fn_returniung_enum_flag [E2]" [ E2 ] res2;
  Alcotest.(check enum_flag_list)
    "test_fn_returniung_enum_flag [E1; E2]" [ E1; E2 ] res3

let test_fn_lwt_jobs_returning_enum_flag () =
  let open Flag.Variants in
  let args = [ []; [ E1 ]; [ E2 ]; [ E1; E2 ] ] in
  let res =
    List.map
      (fun arg -> Lwt_main.run (fn_lwt_jobs_returning_enum_flag arg))
      args
  in
  List.iter2
    (fun arg res ->
      Alcotest.(check enum_flag_list)
        "test_fn_lwt_jobs_returning_enum_flag" arg res)
    args res

let test_fn_lwt_jobs_returning_enum_flag_setting_errno () =
  let open Flag.Variants in
  let args = [ []; [ E1 ]; [ E2 ]; [ E1; E2 ] ] in
  let res =
    List.map
      (fun arg ->
        Lwt_main.run (fn_lwt_jobs_returning_enum_flag_setting_errno arg))
      args
  in
  List.iter2
    (fun arg (res, errno) ->
      Alcotest.(check int) "test_fn_lwt_jobs_returning_enum_flag" 7 errno;
      Alcotest.(check enum_flag_list)
        "test_fn_lwt_jobs_returning_enum_flag" arg res)
    args res

let test_fn_expecting_nonnull_string () =
  Alcotest.(check int)
    "fn_expecting_nonnull_string" 5
    (fn_expecting_nonnull_string "hello")

let test_fn_with_array_arg () =
  Alcotest.(check int) "fn_with_array_arg" 0 (fn_with_array_arg []);
  Alcotest.(check int) "fn_with_array_arg" 10 (fn_with_array_arg [ 1; 2; 3; 4 ])

let test_fn_with_bool_array_and_string_arg () =
  let cases =
    [
      (false, [], None);
      (false, [ true ], None);
      (false, [ false ], None);
      (false, [ false; true ], None);
      (false, [ true ], None);
      (true, [], Some "hello");
      (true, [ true ], Some "hello");
      (false, [ false ], Some "hello");
      (false, [ false; true ], Some "hello");
      (true, [ true ], Some "hello");
    ]
  in
  List.iteri
    (fun i (exp, bools, strings) ->
      Alcotest.(check bool)
        ("test_fn_with_bool_array_and_string_arg " ^ string_of_int i)
        exp
        (fn_with_bool_array_and_string_arg bools strings))
    cases

let test_fn_with_array_arg_setting_errno () =
  let cases = [ (8, 0, []); (8, 10, [ 1; 2; 3; 4 ]) ] in
  List.iter
    (fun (exp_errno, exp_res, args) ->
      let res, errno = fn_with_array_arg_setting_errno args in
      Alcotest.(check int)
        "fn_with_array_arg_setting_errno (errno)" exp_errno errno;
      Alcotest.(check int) "fn_with_array_arg_setting_errno (res)" exp_res res)
    cases

let () =
  let open Alcotest in
  run "Function"
    [
      ( "Examples",
        [
          test_case "simple_fun" `Quick test_simple_fn;
          test_case "simple_fun_no_explicit_void" `Quick
            test_simple_fn_no_explicit_void;
          test_case "test_fn_with_unnamed_arg" `Quick test_fn_with_unnamed_arg;
          test_case "test_fn_with_named_arg" `Quick test_fn_with_named_arg;
          test_case "test_fn_with_qualified_arg" `Quick
            test_fn_with_qualified_arg;
          test_case "test_fn_with_pointer_arg" `Quick test_fn_with_pointer_arg;
          test_case "test_fn_with_fn_pointer_arg" `Quick
            test_fn_with_fn_pointer_arg;
          test_case "test_fn_with_string" `Quick test_fn_with_string;
          test_case "test_fn_setting_errno" `Quick test_fn_setting_errno;
          test_case "test_fn_lwt_preemptive" `Quick test_fn_lwt_preemptive;
          test_case "test_fn_lwt_preemptive_setting_errno" `Quick
            test_fn_lwt_preemptive_setting_errno;
          test_case "test_fn_lwt_job" `Quick test_fn_lwt_job;
          test_case "test_fn_lwt_job_setting_errno" `Quick
            test_fn_lwt_job_setting_errno;
          test_case "test_fn_variadic_print_format" `Quick
            test_fn_variadic_print_format;
          test_case "test_fn_lwt_job_variadic_print_format" `Quick
            test_fn_lwt_job_variadic_print_format;
          test_case "test_fn_lwt_preemptive_variadic_print_format" `Quick
            test_fn_lwt_preemptive_variadic_print_format;
          test_case "test_fn_variadic_print_format_setting_errno" `Quick
            test_fn_variadic_print_format_setting_errno;
          test_case "test_fn_lwt_job_variadic_print_format_setting_errno" `Quick
            test_fn_lwt_job_variadic_print_format_setting_errno;
          test_case "test_fn_lwt_preemptive_variadic_print_format_setting_errno"
            `Quick test_fn_lwt_preemptive_variadic_print_format_setting_errno;
          test_case "test_fn_with_enum_flag" `Quick test_fn_with_enum_flag;
          test_case "test_fn_with_enum_flag_setting_errno" `Quick
            test_fn_with_enum_flag_setting_errno;
          test_case "test_fn_returning_enum_flag" `Quick
            test_fn_returning_enum_flag;
          test_case "test_fn_lwt_jobs_returning_enum_flag" `Quick
            test_fn_lwt_jobs_returning_enum_flag;
          test_case "test_fn_lwt_jobs_returning_enum_flag_setting_errno" `Quick
            test_fn_lwt_jobs_returning_enum_flag_setting_errno;
          test_case "test_fn_expecting_nonnull_string" `Quick
            test_fn_expecting_nonnull_string;
          test_case "test_fn_with_array_arg" `Quick test_fn_with_array_arg;
          test_case "test_fn_with_bool_array_and_string_arg" `Quick
            test_fn_with_bool_array_and_string_arg;
          test_case "test_fn_with_array_arg_setting_errno" `Quick
            test_fn_with_array_arg_setting_errno;
        ] );
    ]
