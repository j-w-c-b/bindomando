type t =
  | Identifier of string
  | Assignment of {
      identifier : t;
      value : t;
    }
  | String_literal of string
  | Unary_expression of {
      operator : string;
      argument : t;
    }
  | Binary_expression of {
      operator : string;
      operands : t * t;
    }
  | Integer of {
      value : int option;
      suffix : string option;
      original_value : string;
    }
  | Float of {
      value : float;
      suffix : string option;
    }
  | Char of string
  | Call of {
      fn : string;
      parameters : t list;
    }
[@@deriving show]

val parse : Treesitter.Node.t -> t
val parse_number_literal : string -> t
