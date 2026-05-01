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
  FLAG_ENUM with type t = S.t and type u = S.Underlying_type.t
