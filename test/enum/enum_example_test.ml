open Enum_example

let anon =
  let open M___bindomando_enum_1 in
  Alcotest.testable
    (fun f t ->
      match t with
      | Anon1 -> Format.fprintf f "%s" "Anon1"
      | Anon2 -> Format.fprintf f "%s" "Anon2"
      | Anon3 -> Format.fprintf f "%s" "Anon3")
    ( = )

let test_anon () =
  let open M___bindomando_enum_1 in
  let a1 = Anon1 and a2 = Anon2 and a3 = Anon3 in
  let a1_e = anon1 and a2_e = anon2 and a3_e = anon3 in
  Alcotest.(check int64) "a1" a1_e 0L;
  Alcotest.(check anon) "a1" a1 Anon1;
  Alcotest.(check int64) "a2" a2_e 99L;
  Alcotest.(check anon) "a2" a2 Anon2;
  Alcotest.(check int64) "a3" a3_e 100L;
  Alcotest.(check anon) "a3" a3 Anon3

let tanon =
  let open Tanon in
  Alcotest.testable
    (fun f t ->
      match t with
      | Tanon1 -> Format.fprintf f "%s" "Tanon1"
      | Tanon2 -> Format.fprintf f "%s" "Tanon2"
      | Tanon3 -> Format.fprintf f "%s" "Tanon3"
      | Tanon4 -> Format.fprintf f "%s" "Tanon4")
    ( = )

let test_tanon () =
  let open Tanon in
  let t1 = Tanon1 and t2 = Tanon2 and t3 = Tanon3 and t4 = Tanon4 in
  let t1_e = tanon1 and t2_e = tanon2 and t3_e = tanon3 and t4_e = tanon4 in
  Alcotest.(check int64) "t1" t1_e 42L;
  Alcotest.(check tanon) "t1" t1 Tanon1;
  Alcotest.(check int64) "t2" t2_e 43L;
  Alcotest.(check tanon) "t2" t2 Tanon2;
  Alcotest.(check int64) "t3" t3_e 44L;
  Alcotest.(check tanon) "t3" t3 Tanon3;
  Alcotest.(check int64) "t4" t4_e 45L;
  Alcotest.(check tanon) "t4" t4 Tanon4

let tagged =
  let open Enum_tagged in
  Alcotest.testable
    (fun f t ->
      match t with
      | Tagged1 -> Format.fprintf f "Tagged1"
      | Tagged2 -> Format.fprintf f "Tagged2"
      | Tagged3 -> Format.fprintf f "Tagged3")
    ( = )

let test_tagged () =
  let open Enum_tagged in
  let t1 = Tagged1 and t2 = Tagged2 and t3 = Tagged3 in
  let t1_e = tagged1 and t2_e = tagged2 and t3_e = tagged3 in
  Alcotest.(check int64) "t1" t1_e 0L;
  Alcotest.(check tagged) "t1" t1 Tagged1;
  Alcotest.(check int64) "t2" t2_e 1L;
  Alcotest.(check tagged) "t2" t2 Tagged2;
  Alcotest.(check int64) "t3" t3_e 2L;
  Alcotest.(check tagged) "t3" t3 Tagged3

let ttagged =
  let open Enum_typedef_tag in
  Alcotest.testable
    (fun f t -> match t with Ttagged1 -> Format.fprintf f "ttagged1")
    ( = )

let test_ttagged_enum () =
  let open Enum_typedef_tag in
  let t1 = Ttagged1 in
  let t1_e = ttagged1 in
  Alcotest.(check int64) "t1" t1_e 0L;
  Alcotest.(check ttagged) "t1" t1 Ttagged1

let test_ttagged_typedef () =
  let open Typedefed_enum in
  let t1 = Ttagged1 in
  let t1_e = ttagged1 in
  Alcotest.(check int64) "t1" t1_e 0L;
  Alcotest.(check ttagged) "t1" t1 Ttagged1

let test_ttagged_typedef_equivalence () =
  let e_t1 = Enum_typedef_tag.Ttagged1 and t_t1 = Typedefed_enum.Ttagged1 in
  Alcotest.(check ttagged) "t1" e_t1 t_t1

let test_flag_enum_write () =
  Alcotest.(check int) "[]" 0 (Enum_flag_enum.write []);
  Alcotest.(check int) "[Flag_1]" 1 (Enum_flag_enum.write [ Flag_1 ]);
  Alcotest.(check int) "[Flag_2]" 2 (Enum_flag_enum.write [ Flag_2 ]);
  Alcotest.(check int)
    "[Flag_1; Flag_2]" 3
    (Enum_flag_enum.write [ Flag_1; Flag_2 ]);
  Alcotest.(check int) "[Flag_3]" 4 (Enum_flag_enum.write [ Flag_3 ]);
  Alcotest.(check int)
    "[Flag_1; Flag_3]" 5
    (Enum_flag_enum.write [ Flag_1; Flag_3 ]);
  Alcotest.(check int)
    "[Flag_2; Flag_3]" 6
    (Enum_flag_enum.write [ Flag_2; Flag_3 ]);
  Alcotest.(check int)
    "[Flag_1; Flag_2; Flag_3]" 7
    (Enum_flag_enum.write [ Flag_1; Flag_2; Flag_3 ])

let flag_enum_list =
  let open Bindomando_C.Types.Enum_flag_enum in
  Alcotest.testable
    (fun f t ->
      Format.fprintf f "[%s]"
        (String.concat "; "
           (List.map
              (function
                | Flag_1 -> "Flag_1" | Flag_2 -> "Flag_2" | Flag_3 -> "Flag_3")
              t)))
    (fun l r -> List.for_all (fun e -> List.mem e r) l)

let test_flag_enum_read () =
  Alcotest.(check flag_enum_list) "[]" [] (Enum_flag_enum.read 0);
  Alcotest.(check flag_enum_list) "[Flag_1]" [ Flag_1 ] (Enum_flag_enum.read 1);
  Alcotest.(check flag_enum_list) "[Flag_2]" [ Flag_2 ] (Enum_flag_enum.read 2);
  Alcotest.(check flag_enum_list)
    "[Flag_1; Flag_2]" [ Flag_1; Flag_2 ] (Enum_flag_enum.read 3);
  Alcotest.(check flag_enum_list) "[Flag_3]" [ Flag_3 ] (Enum_flag_enum.read 4);
  Alcotest.(check flag_enum_list)
    "[Flag_1; Flag_3]" [ Flag_1; Flag_3 ] (Enum_flag_enum.read 5);
  Alcotest.(check flag_enum_list)
    "[Flag_2; Flag_3]" [ Flag_2; Flag_3 ] (Enum_flag_enum.read 6);
  Alcotest.(check flag_enum_list)
    "[Flag_1; Flag_2; Flag_3]" [ Flag_1; Flag_2; Flag_3 ]
    (Enum_flag_enum.read 7)

let () =
  let open Alcotest in
  run "Enum"
    [
      ( "Enumerations",
        [
          test_case "Anon" `Quick test_anon;
          test_case "Typedef to anon" `Quick test_tanon;
          test_case "Tagged" `Quick test_tagged;
          test_case "Typedef to Tagged using Enum" `Quick test_ttagged_enum;
          test_case "Typedef to Tagged using Typedef" `Quick
            test_ttagged_typedef;
          test_case "Equivalence of enum and typedef constructors" `Quick
            test_ttagged_typedef_equivalence;
          test_case "Flag enum write" `Quick test_flag_enum_write;
          test_case "Flag enum read" `Quick test_flag_enum_read;
        ] );
    ]
