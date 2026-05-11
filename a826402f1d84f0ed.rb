# Classe base (pai)
class Animal
  def initialize(nome)
    @nome = nome
  end

  def speak
    "Algum som genérico"
  end

  def info
    "Eu sou um animal chamado #{@nome}"
  end
end

# Classe derivada (filha) com herança
class Cachorro < Animal
  # Sobrescrita do método speak
  def speak
    "Au au!"
  end

  # Sobrescrita do método info com extensão
  def info
    "#{super} e sou um cachorro"
  end

  # Método específico da classe Cachorro
  def buscar_bola
    "#{@nome} está buscando a bola"
  end
end

# Exemplo de uso
if __FILE__ == $PROGRAM_NAME
  animal = Animal.new("Genérico")
  cachorro = Cachorro.new("Rex")

  puts animal.info
  puts animal.speak
  puts "---"
  puts cachorro.info
  puts cachorro.speak
  puts cachorro.buscar_bola
end
