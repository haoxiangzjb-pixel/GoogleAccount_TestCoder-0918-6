// Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
  
  // 添加计算到另一个点距离的方法
  def distanceTo(other: Point): Double = {
    math.sqrt(math.pow(x - other.x, 2) + math.pow(y - other.y, 2))
  }
}

object PointApp extends App {
  // 创建坐标点实例
  val point1 = Point(3.5, 4.2)
  val point2 = Point(1.0, 2.0)
  
  println(s"坐标点1: $point1")
  println(s"坐标点2: $point2")
  
  // 计算两点间距离
  val distance = point1.distanceTo(point2)
  println(f"两点间距离: $distance%.2f")
  
  // 演示不可变性和copy方法
  val point3 = point1.copy(x = 5.0)
  println(s"复制并修改后的点: $point3")
  
  // 演示模式匹配
  point1 match {
    case Point(x, y) if x == 0 && y == 0 => println("这是原点")
    case Point(x, y) if x == 0 => println("在Y轴上")
    case Point(x, y) if y == 0 => println("在X轴上")
    case Point(x, y) if x > 0 && y > 0 => println("在第一象限")
    case Point(x, y) if x < 0 && y > 0 => println("在第二象限")
    case Point(x, y) if x < 0 && y < 0 => println("在第三象限")
    case Point(x, y) if x > 0 && y < 0 => println("在第四象限")
    case _ => println("其他情况")
  }
}