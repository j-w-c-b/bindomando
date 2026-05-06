 [@@@warning "-33"]
open Ctypes

module Bindomando_C = Bindomando_C

open (struct module F = Ctypes end)

open Bindomando_C.Types



  module B = struct
    include B

  end

  module C = struct
    include C

  end

  module Uc = struct
    include Uc

  end

  module I = struct
    include I

  end

  module Ui = struct
    include Ui

  end

  module L = struct
    include L

  end

  module Ul = struct
    include Ul

  end

  module Ll = struct
    include Ll

  end

  module Ull = struct
    include Ull

  end

  module Fl = struct
    include Fl

  end

  module D = struct
    include D

  end

(* Function parameter types *)
open Bindomando_C.Functions_sequential_ignore_errno

(* Functions *)

(* Constants *)
include Bindomando_C.Constants

let scalar_b = !@ scalar_b

let scalar_c = !@ scalar_c

let scalar_i = !@ scalar_i

let scalar_uc = !@ scalar_uc