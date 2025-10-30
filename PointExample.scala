// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double)

object PointExample extends App {
  // 创建一个Point实例
  val point = Point(3.5, 7.2)
  println(s"创建的坐标点: $point")
  
  // 在实际的Scala环境中，我们可以这样保存到随机命名的文件：
  // import scala.util.Random
  // import java.io.PrintWriter
  // 
  // val randomFileName = s"point_${Random.nextInt(10000)}.txt"
  // val writer = new PrintWriter(randomFileName)
  // writer.write(point.toString)
  // writer.close()
  // 
  // println(s"坐标点已保存到文件: $randomFileName")
}