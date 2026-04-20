open Ctypes
open Scalar_example

let test_b_constructors () =
  let t : B.t = true and f : B.t = false in
  Alcotest.(check bool) "True" t true;
  Alcotest.(check bool) "False" f false

let test_b_type_values () =
  let t = allocate B.t true and f = allocate B.t false in
  Alcotest.(check bool) "True" !@t true;
  Alcotest.(check bool) "False" !@f false

let test_c_constructors () =
  let t : C.t = 't' and f : C.t = 'f' in
  Alcotest.(check char) "t" t 't';
  Alcotest.(check char) "f" f 'f'

let test_c_type_values () =
  let t = allocate C.t 't' and f = allocate C.t 'f' in
  Alcotest.(check char) "t" !@t 't';
  Alcotest.(check char) "f" !@f 'f'

let uc_testable = Alcotest.testable Unsigned.UChar.pp Unsigned.UChar.equal

let test_uc_constructors () =
  let t : Uc.t = Unsigned.UChar.of_int (Char.code 't')
  and f : Uc.t = Unsigned.UChar.of_int (Char.code 'f') in
  Alcotest.(check uc_testable) "t" t (Unsigned.UChar.of_int (Char.code 't'));
  Alcotest.(check uc_testable) "f" f (Unsigned.UChar.of_int (Char.code 'f'))

let test_uc_type_values () =
  let t = allocate Uc.t (Unsigned.UChar.of_int (Char.code 't'))
  and f = allocate Uc.t (Unsigned.UChar.of_int (Char.code 'f')) in
  Alcotest.(check uc_testable) "t" !@t (Unsigned.UChar.of_int (Char.code 't'));
  Alcotest.(check uc_testable) "f" !@f (Unsigned.UChar.of_int (Char.code 'f'))

let test_i_constructors () =
  let ft : I.t = 42 and n1 : I.t = -1 in
  Alcotest.(check int) "ft" ft 42;
  Alcotest.(check int) "n1" n1 (-1)

let test_i_type_values () =
  let ft = allocate I.t 42 and n1 = allocate I.t (-1) in
  Alcotest.(check int) "ft" !@ft 42;
  Alcotest.(check int) "n1" !@n1 (-1)

let ui_testable = Alcotest.testable Unsigned.UInt.pp Unsigned.UInt.equal

let test_ui_constructors () =
  let ft : Ui.t = Unsigned.UInt.of_int 42
  and n1 : Ui.t = Unsigned.UInt.of_int (-1) in
  Alcotest.(check ui_testable) "ft" ft (Unsigned.UInt.of_int 42);
  Alcotest.(check ui_testable) "n1" n1 (Unsigned.UInt.of_int (-1))

let test_ui_type_values () =
  let ft = allocate Ui.t (Unsigned.UInt.of_int 42)
  and n1 = allocate Ui.t (Unsigned.UInt.of_int (-1)) in
  Alcotest.(check ui_testable) "ft" !@ft (Unsigned.UInt.of_int 42);
  Alcotest.(check ui_testable) "n1" !@n1 (Unsigned.UInt.of_int (-1))

let l_testable = Alcotest.testable Signed.Long.pp Signed.Long.equal

let test_l_constructors () =
  let ft : L.t = Signed.Long.of_int 42 and n1 : L.t = Signed.Long.of_int (-1) in
  Alcotest.(check l_testable) "ft" ft (Signed.Long.of_int 42);
  Alcotest.(check l_testable) "n1" n1 (Signed.Long.of_int (-1))

let test_l_type_values () =
  let ft = allocate L.t (Signed.Long.of_int 42)
  and n1 = allocate L.t (Signed.Long.of_int (-1)) in
  Alcotest.(check l_testable) "ft" !@ft (Signed.Long.of_int 42);
  Alcotest.(check l_testable) "n1" !@n1 (Signed.Long.of_int (-1))

let ul_testable = Alcotest.testable Unsigned.ULong.pp Unsigned.ULong.equal

let test_ul_constructors () =
  let ft : Ul.t = Unsigned.ULong.of_int 42
  and n1 : Ul.t = Unsigned.ULong.of_int (-1) in
  Alcotest.(check ul_testable) "ft" ft (Unsigned.ULong.of_int 42);
  Alcotest.(check ul_testable) "n1" n1 (Unsigned.ULong.of_int (-1))

let test_ul_type_values () =
  let ft = allocate Ul.t (Unsigned.ULong.of_int 42)
  and n1 = allocate Ul.t (Unsigned.ULong.of_int (-1)) in
  Alcotest.(check ul_testable) "ft" !@ft (Unsigned.ULong.of_int 42);
  Alcotest.(check ul_testable) "n1" !@n1 (Unsigned.ULong.of_int (-1))

let ll_testable = Alcotest.testable Signed.LLong.pp Signed.LLong.equal

let test_ll_constructors () =
  let ft : Ll.t = Signed.LLong.of_int 42
  and n1 : Ll.t = Signed.LLong.of_int (-1) in
  Alcotest.(check ll_testable) "ft" ft (Signed.LLong.of_int 42);
  Alcotest.(check ll_testable) "n1" n1 (Signed.LLong.of_int (-1))

let test_ll_type_values () =
  let ft = allocate Ll.t (Signed.LLong.of_int 42)
  and n1 = allocate Ll.t (Signed.LLong.of_int (-1)) in
  Alcotest.(check ll_testable) "ft" !@ft (Signed.LLong.of_int 42);
  Alcotest.(check ll_testable) "n1" !@n1 (Signed.LLong.of_int (-1))

let ull_testable = Alcotest.testable Unsigned.ULLong.pp Unsigned.ULLong.equal

let test_ull_constructors () =
  let ft : Ull.t = Unsigned.ULLong.of_int 42
  and n1 : Ull.t = Unsigned.ULLong.of_int (-1) in
  Alcotest.(check ull_testable) "ft" ft (Unsigned.ULLong.of_int 42);
  Alcotest.(check ull_testable) "n1" n1 (Unsigned.ULLong.of_int (-1))

let test_ull_type_values () =
  let ft = allocate Ull.t (Unsigned.ULLong.of_int 42)
  and n1 = allocate Ull.t (Unsigned.ULLong.of_int (-1)) in
  Alcotest.(check ull_testable) "ft" !@ft (Unsigned.ULLong.of_int 42);
  Alcotest.(check ull_testable) "n1" !@n1 (Unsigned.ULLong.of_int (-1))

let test_f_constructors () =
  let ft : Fl.t = 42.0 and n1 : Fl.t = -1.0 in
  Alcotest.(check (float 0.1)) "ft" ft 42.0;
  Alcotest.(check (float 0.1)) "n1" n1 (-1.0)

let test_f_type_values () =
  let ft = allocate Fl.t 42.0 and n1 = allocate Fl.t (-1.0) in
  Alcotest.(check (float 0.1)) "ft" !@ft 42.;
  Alcotest.(check (float 0.1)) "n1" !@n1 (-1.)

let test_d_constructors () =
  let ft : D.t = 42.0 and n1 : D.t = -1.0 in
  Alcotest.(check (float 0.1)) "ft" ft 42.0;
  Alcotest.(check (float 0.1)) "n1" n1 (-1.0)

let test_d_type_values () =
  let ft = allocate D.t 42.0 and n1 = allocate D.t (-1.0) in
  Alcotest.(check (float 0.1)) "ft" !@ft 42.;
  Alcotest.(check (float 0.1)) "n1" !@n1 (-1.)

let test_b_constants () =
  let c : B.t = scalar_b in
  Alcotest.(check bool) "b" c true

let test_c_constants () =
  let c : C.t = scalar_c in
  Alcotest.(check char) "c" c 'c'

let test_uc_constants () =
  let uc : Uc.t = scalar_uc in
  Alcotest.(check uc_testable) "c" uc (Unsigned.UChar.of_int 41)

let () =
  let open Alcotest in
  run "Scalar"
    [
      ( "Constructors",
        [
          test_case "B" `Quick test_b_constructors;
          test_case "C" `Quick test_c_constructors;
          test_case "UC" `Quick test_uc_constructors;
          test_case "I" `Quick test_i_constructors;
          test_case "UI" `Quick test_ui_constructors;
          test_case "L" `Quick test_l_constructors;
          test_case "UL" `Quick test_ul_constructors;
          test_case "LL" `Quick test_ll_constructors;
          test_case "ULL" `Quick test_ull_constructors;
          test_case "F" `Quick test_f_constructors;
          test_case "D" `Quick test_d_constructors;
        ] );
      ( "Type_values",
        [
          test_case "B" `Quick test_b_type_values;
          test_case "C" `Quick test_c_type_values;
          test_case "UC" `Quick test_uc_type_values;
          test_case "I" `Quick test_i_type_values;
          test_case "UI" `Quick test_ui_type_values;
          test_case "L" `Quick test_l_type_values;
          test_case "UL" `Quick test_ul_type_values;
          test_case "LL" `Quick test_ll_type_values;
          test_case "ULL" `Quick test_ull_type_values;
          test_case "F" `Quick test_f_type_values;
          test_case "D" `Quick test_d_type_values;
        ] );
      ( "Constants",
        [
          test_case "B" `Quick test_b_constants;
          test_case "C" `Quick test_c_constants;
          test_case "UC" `Quick test_uc_constants;
        ] );
    ]
