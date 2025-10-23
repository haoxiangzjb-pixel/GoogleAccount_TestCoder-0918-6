(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* Power and exponentiation *)
  let square x = x *. x
  let cube x = x *. x *. x
  let power x n = 
    let rec pow acc n = 
      if n <= 0 then acc
      else pow (acc *. x) (n - 1)
    in pow 1.0 n
  
  (* Square root *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x
  
  (* Absolute value *)
  let abs x = if x >= 0.0 then x else ~-.x
  
  (* Trigonometric functions *)
  let sin = Stdlib.sin
  let cos = Stdlib.cos
  let tan = Stdlib.tan
  let asin = Stdlib.asin
  let acos = Stdlib.acos
  let atan = Stdlib.atan
  let atan2 y x = Stdlib.atan2 y x
  
  (* Logarithmic functions *)
  let log = Stdlib.log  (* natural logarithm *)
  let log10 = Stdlib.log10
  let exp = Stdlib.exp
  
  (* Constants *)
  let pi = Stdlib.pi
  let e = exp 1.0
  
  (* Maximum and minimum *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y
  
  (* Factorial *)
  let factorial n =
    let rec fact acc n =
      if n <= 1 then acc
      else fact (acc * n) (n - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n
  
  (* Greatest Common Divisor *)
  let rec gcd a b =
    if b = 0 then abs a
    else gcd b (a mod b)
  
  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else (abs (a * b)) / (gcd a b)
  
  (* Round to specified decimal places *)
  let round_to_decimal_places value places =
    let multiplier = 10.0 ** (float_of_int places) in
    (value *. multiplier) |> round |> float_of_int /. multiplier
end