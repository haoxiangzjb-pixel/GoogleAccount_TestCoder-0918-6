class Pessoa {
  String nome;
  int idade;
  String? cidade;

  // Construtor nomeado
  Pessoa.nomeado(this.nome, this.idade, {this.cidade = 'Desconhecida'});

  // Método para exibir informações
  void exibirInformacoes() {
    print('Nome: $nome');
    print('Idade: $idade');
    print('Cidade: $cidade');
  }
}

// Exemplo de uso
void main() {
  var pessoa1 = Pessoa.nomeado('João', 30);
  var pessoa2 = Pessoa.nomeado('Maria', 25, cidade: 'São Paulo');

  pessoa1.exibirInformacoes();
  print('---');
  pessoa2.exibirInformacoes();
}