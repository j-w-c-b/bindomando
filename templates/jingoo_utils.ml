let rec pp_print_jingoo_obj_field f (k, v) =
  Format.fprintf f "@[@[%S:@]@;<1 2>%a@]" k pp_print_jingoo v

and pp_print_jingoo f t =
  let open Jingoo.Jg_types in
  match t with
  | Tnull -> Format.fprintf f "null"
  | Tint t -> Format.fprintf f "%d" t
  | Tbool t -> Format.fprintf f "%B" t
  | Tfloat t -> Format.fprintf f "%f" t
  | Tstr t | Tsafe t -> Format.fprintf f "%S" t
  | Thash t ->
      Format.fprintf f "@[<hov 2>{%a}@]"
        Format.(
          pp_print_seq
            ~pp_sep:(fun f () -> Format.fprintf f ",@ ")
            pp_print_jingoo_obj_field)
        (Hashtbl.to_seq t)
  | Tpat _ -> Format.fprintf f "Tpat ()"
  | Tobj t ->
      Format.fprintf f "@[<v 0>{@;<0 2>@[<v 0>%a@]@,}@]"
        Format.(
          pp_print_list
            ~pp_sep:(fun f () -> Format.fprintf f ",@,")
            pp_print_jingoo_obj_field)
        t
  | Tlist t ->
      Format.fprintf f "@[<v 0>[@;<0 2>@[<v 0>%a@]@,]@]"
        Format.(
          pp_print_list
            ~pp_sep:(fun f () -> Format.fprintf f ",@ ")
            pp_print_jingoo)
        t
  | Tset t ->
      Format.fprintf f "@[<hov 2>{%a}@]"
        Format.(
          pp_print_list
            ~pp_sep:(fun f () -> Format.fprintf f ",@ ")
            pp_print_jingoo)
        t
  | Tfun _ -> Format.fprintf f "Tfun ()"
  | Tarray t ->
      Format.fprintf f "@[<hov 2>[|%a|]@]"
        Format.(
          pp_print_array
            ~pp_sep:(fun f () -> Format.fprintf f ";@ ")
            pp_print_jingoo)
        t
  | Tlazy _ -> Format.fprintf f "LAZY"
  | Tvolatile t -> pp_print_jingoo f (t ())
