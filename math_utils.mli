(* OCaml module interface for mathematical functions *)

module MathUtils : sig
  (* Basic arithmetic operations *)
  val add : float -> float -> float
  val subtract : float -> float -> float
  val multiply : float -> float -> float
  val divide : float -> float -> float
  
  (* Power and root functions *)
  val power : float -> float -> float
  val square : float -> float
  val cube : float -> float
  val sqrt : float -> float
  
  (* Trigonometric functions *)
  val sin : float -> float
  val cos : float -> float
  val tan : float -> float
  val asin : float -> float
  val acos : float -> float
  val atan : float -> float
  val atan2 : float -> float -> float
  
  (* Exponential and logarithmic functions *)
  val exp : float -> float
  val log : float -> float  (* natural logarithm *)
  val log10 : float -> float
  val log_base : float -> float -> float
  
  (* Constants *)
  val pi : float
  val e : float
  
  (* Absolute value and sign *)
  val abs : float -> float
  val sign : float -> float
  
  (* Minimum and maximum *)
  val min : float -> float -> float
  val max : float -> float -> float
  
  (* Round functions *)
  val round : float -> float
  
  (* Factorial *)
  val factorial : int -> int
  
  (* Greatest Common Divisor *)
  val gcd : int -> int -> int
  
  (* Least Common Multiple *)
  val lcm : int -> int -> int
  
  (* Degrees to radians and vice versa *)
  val deg_to_rad : float -> float
  val rad_to_deg : float -> float
end