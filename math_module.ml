(* OCaml数学函数模块 *)
module Math = struct
  (* 基础运算函数 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算和根运算 *)
  let power x y = x ** y
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x

  (* 对数和指数函数 *)
  let exp x = exp x
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x  (* 以10为底的对数 *)
  
  (* 绝对值和符号函数 *)
  let abs x = if x >= 0.0 then x else -. x
  let sign x = 
    if x > 0.0 then 1.0 
    else if x < 0.0 then -1.0 
    else 0.0

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 四舍五入函数 *)
  let round x = 
    if x >= 0.0 then 
      floor (x +. 0.5) 
    else 
      ceil (x -. 0.5)

  let ceil x = ceil x
  let floor x = floor x

  (* 常数定义 *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
end