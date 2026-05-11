(* Math module with common mathematical functions *)

(* Basic arithmetic operations *)
let square x = x *. x
let cube x = x *. x *. x
let power base exp = base ** exp

(* Absolute value and sign *)
let abs_float x = if x < 0.0 then -.x else x
let sign x = if x > 0.0 then 1.0 else if x < 0.0 then -1.0 else 0.0

(* Rounding functions *)
let round x = floor (x +. 0.5)
let ceil_int x = int_of_float (ceil x)
let floor_int x = int_of_float (floor x)

(* Trigonometric functions (wrappers around Stdlib) *)
let sin_deg deg = sin (deg *. (Float.pi /. 180.0))
let cos_deg deg = cos (deg *. (Float.pi /. 180.0))
let tan_deg deg = tan (deg *. (Float.pi /. 180.0))
let rad_to_deg rad = rad *. (180.0 /. Float.pi)
let deg_to_rad deg = deg *. (Float.pi /. 180.0)

(* Exponential and logarithmic functions *)
let exp_func x = exp x
let log_nat x = log x
let log10 x = log10 x
let sqrt_func x = sqrt x

(* Min/Max for two floats *)
let min_float a b = if a < b then a else b
let max_float a b = if a > b then a else b

(* Clamp function to restrict value within range *)
let clamp ~min_val ~max_val x =
  if x < min_val then min_val
  else if x > max_val then max_val
  else x

(* Linear interpolation *)
let lerp a b t = a +. (b -. a) *. t

(* Distance calculations *)
let distance_2d (x1, y1) (x2, y2) =
  sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

let hypotenuse a b = sqrt (a ** 2.0 +. b ** 2.0)

(* Constants *)
let pi = Float.pi
let e = exp 1.0
let phi = (1.0 +. sqrt 5.0) /. 2.0  (* Golden ratio *)

(* Integer GCD using Euclidean algorithm *)
let rec gcd a b =
  let a = abs a in
  let b = abs b in
  if b = 0 then a else gcd b (a mod b)

(* Integer LCM *)
let lcm a b =
  if a = 0 || b = 0 then 0
  else abs (a * b) / gcd a b

(* Factorial for integers (returns float for large values) *)
let factorial n =
  let rec aux acc i =
    if i > n then acc else aux (acc *. float_of_int i) (i + 1)
  in
  if n < 0 then invalid_arg "factorial: negative input"
  else aux 1.0 0

(* Fibonacci number (iterative, returns float) *)
let fibonacci n =
  if n < 0 then invalid_arg "fibonacci: negative input"
  else if n <= 1 then float_of_int n
  else
    let rec aux a b i =
      if i = n then a else aux b (a +. b) (i + 1)
    in
    aux 0.0 1.0 2

(* Check if integer is prime *)
let is_prime n =
  if n <= 1 then false
  else if n <= 3 then true
  else if n mod 2 = 0 || n mod 3 = 0 then false
  else
    let limit = int_of_float (sqrt (float_of_int n)) in
    let rec check i =
      if i > limit then true
      else if n mod i = 0 || n mod (i + 2) = 0 then false
      else check (i + 6)
    in
    check 5
