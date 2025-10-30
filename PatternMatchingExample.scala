object PatternMatchingExample extends App {
  def matchExample(x: Any): String = x match {
    case 1 => "Es uno"
    case "hola" => "Es hola"
    case n: Int if n < 0 => "Es un número negativo"
    case n: Int => s"Es un número positivo: $n"
    case _: String => "Es una cadena"
    case _ => "No coincide con nada"
  }

  // Ejemplos de uso
  println(matchExample(1))        // Imprime: Es uno
  println(matchExample("hola"))   // Imprime: Es hola
  println(matchExample(-5))       // Imprime: Es un número negativo
  println(matchExample(42))       // Imprime: Es un número positivo: 42
  println(matchExample("mundo"))  // Imprime: Es una cadena
  println(matchExample(3.14))     // Imprime: No coincide con nada
}