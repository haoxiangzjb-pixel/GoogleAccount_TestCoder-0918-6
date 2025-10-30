(* OCaml模块：封装数学函数 *)
module Math = struct
  (* 基本运算函数 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then 
      failwith "Division by zero"
    else 
      x / y
  
  (* 幂运算 *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp
  
  (* 绝对值 *)
  let abs x = if x < 0 then -x else x
  
  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* 求平方根 (使用牛顿法) *)
  let sqrt x =
    if x < 0 then failwith "Square root of negative number";
    let rec iter guess =
      let new_guess = (guess +. x /. guess) /. 2.0 in
      if abs_float (new_guess -. guess) < 0.000001 then new_guess
      else iter new_guess
    in
    iter 1.0
  
  (* 阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n
  
  (* 求最大公约数 (欧几里得算法) *)
  let gcd a b =
    let rec gcd_helper a b =
      if b = 0 then a
      else gcd_helper b (a mod b)
    in
    gcd_helper (abs a) (abs b)
  
  (* 求最小公倍数 *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)
end

(* 使用示例 *)
let () =
  print_endline "Math module examples:";
  print_int (Math.add 5 3); print_newline ();
  print_int (Math.subtract 10 4); print_newline ();
  print_int (Math.multiply 6 7); print_newline ();
  print_int (Math.divide 15 3); print_newline ();
  print_int (Math.power 2 8); print_newline ();
  print_int (Math.factorial 5); print_newline ();
  print_int (Math.gcd 48 18); print_newline ();
  print_int (Math.lcm 12 18); print_newline ()