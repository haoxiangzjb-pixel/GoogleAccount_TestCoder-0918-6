(* OCaml module for mathematical functions *)
module Math = struct
  (* Constants *)
  let pi = 3.141592653589793238
  let e = 2.718281828459045235

  (* Basic arithmetic functions *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* Power and root functions *)
  let square x = x *. x
  let cube x = x *. x *. x
  let power base exponent = base ** exponent
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x

  (* Trigonometric functions *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  let atan2 y x = Stdlib.atan2 y x

  (* Exponential and logarithmic functions *)
  let exp x = Stdlib.exp x
  let log x = Stdlib.log x  (* Natural logarithm *)
  let log10 x = Stdlib.log10 x
  let log_base base x = (log x) /. (log base)

  (* Absolute value and sign *)
  let abs x = Stdlib.abs_float x
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0

  (* Minimum and maximum *)
  let max x y = Stdlib.max x y
  let min x y = Stdlib.min x y

  (* Ceiling, floor, and rounding *)
  let ceil x = Stdlib.ceil x
  let floor x = Stdlib.floor x
  let round x = 
    if x >= 0.0 then Stdlib.floor (x +. 0.5)
    else Stdlib.ceil (x -. 0.5)

  (* Factorial *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* Greatest Common Divisor *)
  let rec gcd a b =
    if b = 0 then abs a
    else gcd b (a mod b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else (abs (a * b)) / (gcd a b)

  (* Check if number is prime *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisors i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisors (i + 2)
      in
      check_divisors 3
end