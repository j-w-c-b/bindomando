[@@@warning "-33"]

open Stubs





open Ctypes

module Types (F : Ctypes.TYPE) = struct
  open F
  (* Declarations of types *)
  module Type_declarations = struct

    

    (**
       Typedef to bool

       @canonical scalar_example.Types.B
    *)
    module B = struct
      type t = bool
      let t : t typ = bool
    end

    

    (**
       Typedef to char

       @canonical scalar_example.Types.C
    *)
    module C = struct
      type t = char
      let t : t typ = char
    end

    

    (**
       Typedef to unsigned char

       @canonical scalar_example.Types.Uc
    *)
    module Uc = struct
      type t = Unsigned.uchar
      let t : t typ = uchar
    end

    

    (**
       Typedef to int

       @canonical scalar_example.Types.I
    *)
    module I = struct
      type t = int
      let t : t typ = int
    end

    

    (**
       Typedef to unsigned int

       @canonical scalar_example.Types.Ui
    *)
    module Ui = struct
      type t = Unsigned.uint
      let t : t typ = uint
    end

    

    (**
       Typedef to long

       @canonical scalar_example.Types.L
    *)
    module L = struct
      type t = Signed.long
      let t : t typ = long
    end

    

    (**
       Typedef to unsigned long

       @canonical scalar_example.Types.Ul
    *)
    module Ul = struct
      type t = Unsigned.ulong
      let t : t typ = ulong
    end

    

    (**
       Typedef to long long

       @canonical scalar_example.Types.Ll
    *)
    module Ll = struct
      type t = Signed.llong
      let t : t typ = llong
    end

    

    (**
       Typedef to unsigned long long

       @canonical scalar_example.Types.Ull
    *)
    module Ull = struct
      type t = Unsigned.ullong
      let t : t typ = ullong
    end

    

    (**
       Typedef to float

       @canonical scalar_example.Types.Fl
    *)
    module Fl = struct
      type t = float
      let t : t typ = float
    end

    

    (**
       Typedef to double

       @canonical scalar_example.Types.D
    *)
    module D = struct
      type t = float
      let t : t typ = double
    end
  end

  open Type_declarations

  (* Definitions of types *)
  module B = struct
    (* model Typedef 2 *)
    type t = bool
    let t : t typ = bool
  end
    
  module C = struct
    (* model Typedef 4 *)
    type t = char
    let t : t typ = char
  end
    
  module Uc = struct
    (* model Typedef 6 *)
    type t = Unsigned.uchar
    let t : t typ = uchar
  end
    
  module I = struct
    (* model Typedef 8 *)
    type t = int
    let t : t typ = int
  end
    
  module Ui = struct
    (* model Typedef 10 *)
    type t = Unsigned.uint
    let t : t typ = uint
  end
    
  module L = struct
    (* model Typedef 12 *)
    type t = Signed.long
    let t : t typ = long
  end
    
  module Ul = struct
    (* model Typedef 14 *)
    type t = Unsigned.ulong
    let t : t typ = ulong
  end
    
  module Ll = struct
    (* model Typedef 16 *)
    type t = Signed.llong
    let t : t typ = llong
  end
    
  module Ull = struct
    (* model Typedef 18 *)
    type t = Unsigned.ullong
    let t : t typ = ullong
  end
    
  module Fl = struct
    (* model Typedef 20 *)
    type t = float
    let t : t typ = float
  end
    
  module D = struct
    (* model Typedef 22 *)
    type t = float
    let t : t typ = double
  end
    (* declarations *)
end