(* Math module encapsulating common mathematical functions *)

(* Calculate the square of a number *)
let square x = x *. x

(* Calculate the cube of a number *)
let cube x = x *. x *. x

(* Calculate the power of a number *)
let power base exponent = base ** exponent

(* Calculate the factorial of a non-negative integer *)
let rec factorial n =
  if n <= 1 then 1
  else n * factorial (n - 1)

(* Calculate the greatest common divisor of two integers *)
let rec gcd a b =
  if b = 0 then a
  else gcd b (a mod b)

(* Calculate the least common multiple of two integers *)
let lcm a b =
  if a = 0 || b = 0 then 0
  else abs (a * b) / gcd a b

(* Check if a number is prime *)
let is_prime n =
  if n <= 1 then false
  else if n = 2 then true
  else if n mod 2 = 0 then false
  else
    let limit = int_of_float (sqrt (float_of_int n)) in
    let rec check_odd i =
      if i > limit then true
      else if n mod i = 0 then false
      else check_odd (i + 2)
    in
    check_odd 3

(* Calculate the nth Fibonacci number *)
let rec fibonacci n =
  if n <= 0 then 0
  else if n = 1 then 1
  else fibonacci (n - 1) + fibonacci (n - 2)

(* Convert degrees to radians *)
let deg_to_rad degrees = degrees *. (Float.pi /. 180.0)

(* Convert radians to degrees *)
let rad_to_deg radians = radians *. (180.0 /. Float.pi)

(* Calculate the area of a circle given its radius *)
let circle_area radius = Float.pi *. radius *. radius

(* Calculate the circumference of a circle given its radius *)
let circle_circumference radius = 2.0 *. Float.pi *. radius

(* Calculate the hypotenuse of a right triangle *)
let hypotenuse a b = sqrt (square a +. square b)

(* Clamp a value between min and max *)
let clamp ~min_val ~max_val x =
  if x < min_val then min_val
  else if x > max_val then max_val
  else x

(* Linear interpolation between two values *)
let lerp a b t = a +. (b -. a) *. t
