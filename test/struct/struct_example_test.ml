open Ctypes
open Struct_example

let pointer =
  Alcotest.testable
    (fun f t -> Format.fprintf f "%ni" (raw_address_of_ptr t))
    ( = )

(* All we can do is use a pointer to a abstract struct type *)
let test_tag_no_fields () =
  let m =
    allocate
      (ptr Struct_tag_no_fields.t)
      (from_voidp Struct_tag_no_fields.t null)
  in
  Alcotest.(check pointer) "Struct_tag_no_fields_ptr" (to_voidp !@m) null

let test_tag_predeclared_with_fields () =
  let open Struct_tag_predeclared_with_fields in
  let s = make 42 in
  Alcotest.(check int) "Tag_predeclared_with_fields" (Get.field s) 42

let test_tagged_with_fields () =
  let open Struct_tagged_with_fields in
  let s = make 42 in
  Alcotest.(check int) "Tagged_with_fields" (Get.field s) 42

let inline_enum_field =
  let open Struct_tagged_with_inline_enum_field.Field_types.Size in
  Alcotest.testable
    (fun f t ->
      match t with
      | Big -> Format.fprintf f "%s" "Big"
      | Small -> Format.fprintf f "%s" "Small")
    ( = )

let test_tagged_with_inline_enum_field () =
  let open Struct_tagged_with_inline_enum_field in
  let s = make Big in
  Alcotest.(check inline_enum_field) "Big" Big (Get.size s);
  Set.size s Small;
  Alcotest.(check inline_enum_field) "Small" Small (Get.size s);
  Alcotest.(check int64) "big" big 0L;
  Alcotest.(check int64) "small" small 1L

let () =
  let open Alcotest in
  run "Struct_example_test"
    [
      ( "Structs",
        [
          test_case "tag_no_fields" `Quick test_tag_no_fields;
          test_case "test_tag_predeclared_with_fields" `Quick
            test_tag_predeclared_with_fields;
          test_case "test_tagged_with_fields" `Quick test_tagged_with_fields;
          test_case "test_tagged_with_inline_enum_field" `Quick
            test_tagged_with_inline_enum_field;
        ] );
    ]
