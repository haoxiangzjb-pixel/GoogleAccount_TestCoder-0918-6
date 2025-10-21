// Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  println(s"创建的坐标点: $point")
  
  // 演示其他功能
  val point2 = Point(1.0, 2.0)
  val point3 = point.copy(x = 5.0) // 使用copy方法创建新实例
  println(s"原始点: $point2")
  println(s"复制并修改后的点: $point3")
  println(s"两点是否相等: ${point == point2}")
}