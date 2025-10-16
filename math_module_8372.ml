(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* Power function *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then failwith "Square root of negative number"
    else
      let rec helper guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.000001 then
          new_guess
        else
          helper new_guess
      in
      helper 1.0

  (* Factorial *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_helper x y =
      if y = 0 then x
      else gcd_helper y (x mod y)
    in
    gcd_helper (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Check if a number is prime *)
  let is_prime n =
    let rec is_prime_helper d =
      if d * d > n then true
      else if n mod d = 0 then false
      else is_prime_helper (d + 1)
    in
    if n < 2 then false
    else is_prime_helper 2

  (* Fibonacci sequence *)
  let fibonacci n =
    let rec fib_helper a b i =
      if i = 0 then a
      else fib_helper b (a + b) (i - 1)
    in
    if n < 0 then failwith "Fibonacci of negative number"
    else fib_helper 0 1 n
end

(* Example usage *)
let () =
  print_endline "Math module examples:";
  print_int (MathFunctions.add 5 3); print_newline ();
  print_int (MathFunctions.factorial 5); print_newline ();
  print_float (MathFunctions.sqrt 16.0); print_newline ();
  print_int (MathFunctions.power 2 8); print_newline ();
  print_int (MathFunctions.gcd 48 18); print_newline ();
  print_int (MathFunctions.lcm 12 18); print_newline ();
  print_endline (string_of_bool (MathFunctions.is_prime 17)); print_newline ();
  print_int (MathFunctions.fibonacci 10); print_newline ()