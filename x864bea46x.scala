// Trait Scala com métodos abstratos e concretos
trait ProcessadorDados {
  // Método abstrato: deve ser implementado pelas classes que usarem o trait
  def processar(dados: List[Int]): List[Int]
  
  // Método abstrato: retorna uma descrição do processamento
  def descricao: String
  
  // Método concreto: usa os métodos abstratos
  def processarEDescrever(dados: List[Int]): String = {
    val resultado = processar(dados)
    s"$descricao: $dados -> $resultado"
  }
  
  // Método concreto: valida se a lista não é vazia
  def validarDados(dados: List[Int]): Boolean = {
    dados.nonEmpty
  }
  
  // Método concreto: calcula estatísticas básicas
  def estatisticas(dados: List[Int]): Option[(Int, Int, Double)] = {
    if (validarDados(dados)) {
      val minimo = dados.min
      val maximo = dados.max
      val media = dados.sum.toDouble / dados.size
      Some((minimo, maximo, media))
    } else {
      None
    }
  }
}

// Exemplo de classe que implementa o trait
class Dobrador extends ProcessadorDados {
  override def processar(dados: List[Int]): List[Int] = {
    dados.map(_ * 2)
  }
  
  override def descricao: String = "Dobrador de valores"
}

// Exemplo de uso
object Main extends App {
  val dobrador = new Dobrador()
  val dados = List(1, 2, 3, 4, 5)
  
  println(dobrador.processarEDescrever(dados))
  
  dobrador.estatisticas(dados) match {
    case Some((min, max, media)) => 
      println(s"Estatísticas: min=$min, max=$max, media=$media")
    case None => 
      println("Dados inválidos")
  }
}
