module type U = sig
  type t

  val zero : t
  val logor : t -> t -> t
  val logand : t -> t -> t
  val equal : t -> t -> bool
end

module type S = sig
  type t

  module Underlying_type : U

  val values : (t * Underlying_type.t) list
end

module type FLAG_ENUM = sig
  type t
  type u

  module Underlying_type : U

  val read : u -> t list
  val write : t list -> u
end

module Make (S : S) :
  FLAG_ENUM with type t = S.t and type u = S.Underlying_type.t = struct
  type t = S.t
  type u = S.Underlying_type.t

  module Underlying_type = S.Underlying_type

  let read flags =
    match
      List.fold_left
        (fun acc (flag, underlying_value) ->
          if
            S.Underlying_type.logand flags underlying_value
            <> Underlying_type.zero
          then flag :: acc
          else acc)
        [] S.values
    with
    | [] ->
        let zero_flag =
          List.find_opt
            (fun (_, value) -> value = Underlying_type.zero)
            S.values
        in
        if Option.is_some zero_flag then [ fst (Option.get zero_flag) ] else []
    | flag_list -> flag_list

  let write flags =
    List.fold_left
      (fun acc ((flag, underlying_value) : t * Underlying_type.t) ->
        if List.mem flag flags then S.Underlying_type.logor acc underlying_value
        else acc)
      Underlying_type.zero S.values
end
