(* OCaml数学函数模块接口 *)
module Math : sig
  (* 基础运算函数 *)
  val add : float -> float -> float
  val subtract : float -> float -> float
  val multiply : float -> float -> float
  val divide : float -> float -> float

  (* 幂运算和根运算 *)
  val power : float -> float -> float
  val square : float -> float
  val cube : float -> float
  val sqrt : float -> float

  (* 三角函数 *)
  val sin : float -> float
  val cos : float -> float
  val tan : float -> float
  val asin : float -> float
  val acos : float -> float
  val atan : float -> float
  val atan2 : float -> float -> float

  (* 对数和指数函数 *)
  val exp : float -> float
  val log : float -> float  (* 自然对数 *)
  val log10 : float -> float  (* 以10为底的对数 *)
  
  (* 绝对值和符号函数 *)
  val abs : float -> float
  val sign : float -> float

  (* 最大值和最小值 *)
  val max : float -> float -> float
  val min : float -> float -> float

  (* 四舍五入函数 *)
  val round : float -> float
  val ceil : float -> float
  val floor : float -> float

  (* 常数定义 *)
  val pi : float
  val e : float
end