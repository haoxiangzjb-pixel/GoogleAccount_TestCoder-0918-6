// Define a Scala case class for a coordinate point
case class CoordinatePoint(x: Double, y: Double) {
  override def toString: String = s"CoordinatePoint(x=$x, y=$y)"
}

object CoordinatePointApp extends App {
  import java.io.PrintWriter
  import scala.util.Random
  
  // Create an instance of the coordinate point
  val point = CoordinatePoint(3.5, 7.2)
  
  // Generate a random filename
  val randomName = "coordinate_point_" + Random.alphanumeric.take(10).mkString("") + ".txt"
  
  // Save the coordinate point to the randomly named file
  val writer = new PrintWriter(randomName)
  writer.write(point.toString)
  writer.close()
  
  println(s"Coordinate point saved to file: $randomName")
  println(s"Point: $point")
}