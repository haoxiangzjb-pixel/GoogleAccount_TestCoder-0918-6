object PatternMatchingAHYZRF {

  // Caso sellado para representar formas geométricas
  sealed trait Shape
  case class Circle(radius: Double) extends Shape
  case class Rectangle(width: Double, height: Double) extends Shape
  case class Triangle(base: Double, height: Double) extends Shape
  case object Point extends Shape

  /**
   * Función que usa pattern matching para calcular el área de una figura geométrica
   */
  def calculateArea(shape: Shape): Double = shape match {
    case Circle(r) => math.Pi * r * r
    case Rectangle(w, h) => w * h
    case Triangle(b, h) => (b * h) / 2.0
    case Point => 0.0
  }

  /**
   * Función que usa pattern matching para describir una forma
   */
  def describeShape(shape: Shape): String = shape match {
    case Circle(r) => s"Círculo con radio $r"
    case Rectangle(w, h) => s"Rectángulo de $w x $h"
    case Triangle(b, h) => s"Triángulo con base $b y altura $h"
    case Point => "Un punto"
  }

  /**
   * Función que usa pattern matching con guardas para clasificar números
   */
  def classifyNumber(n: Int): String = n match {
    case x if x < 0 => "Negativo"
    case 0 => "Cero"
    case x if x > 0 && x < 10 => "Positivo pequeño"
    case x if x >= 10 && x < 100 => "Positivo mediano"
    case _ => "Positivo grande"
  }

  /**
   * Función que usa pattern matching para procesar listas
   */
  def processList[T](list: List[T]): String = list match {
    case Nil => "Lista vacía"
    case head :: Nil => s"Lista con un elemento: $head"
    case first :: second :: Nil => s"Lista con dos elementos: $first, $second"
    case first :: _ => s"Lista larga que comienza con: $first"
  }

  def main(args: Array[String]): Unit = {
    println("=== Ejemplos de Pattern Matching en Scala ===\n")

    // Ejemplos con formas geométricas
    val shapes: List[Shape] = List(
      Circle(5.0),
      Rectangle(4.0, 6.0),
      Triangle(3.0, 8.0),
      Point
    )

    println("Áreas:")
    shapes.foreach { shape =>
      println(s"  ${describeShape(shape)} -> Área: ${calculateArea(shape)}")
    }

    println("\nClasificación de números:")
    val numbers = List(-5, 0, 3, 25, 150)
    numbers.foreach { n =>
      println(s"  $n -> ${classifyNumber(n)}")
    }

    println("\nProcesamiento de listas:")
    val lists = List(
      List[Int](),
      List(42),
      List(1, 2),
      List(10, 20, 30, 40)
    )
    lists.foreach { lst =>
      println(s"  $lst -> ${processList(lst)}")
    }
  }
}
