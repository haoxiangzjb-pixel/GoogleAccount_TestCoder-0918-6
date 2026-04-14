#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor
    Animal(const std::string& n, int i) : nome(n), idade(i) {}

    // Método virtual (pode ser sobrescrito)
    virtual void fazerSom() const {
        std::cout << "O animal está fazendo um som." << std::endl;
    }

    // Método normal
    void mostrarInfo() const {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }

    // Destrutor virtual (importante para herança)
    virtual ~Animal() {
        std::cout << "Destrutor da classe Animal chamado." << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor da classe derivada
    Cachorro(const std::string& n, int i, const std::string& r) 
        : Animal(n, i), raca(r) {}

    // Sobrescrevendo o método fazerSom (polimorfismo)
    void fazerSom() const override {
        std::cout << "O cachorro está latindo: Au Au!" << std::endl;
    }

    // Método específico da classe derivada
    void buscarBolinha() const {
        std::cout << nome << " está buscando a bolinha!" << std::endl;
    }

    // Destrutor
    ~Cachorro() override {
        std::cout << "Destrutor da classe Cachorro chamado." << std::endl;
    }
};

int main() {
    // Criando objeto da classe base
    Animal animalGenerico("Animal Genérico", 5);
    
    // Criando objeto da classe derivada
    Cachorro meuCachorro("Rex", 3, "Golden Retriever");

    std::cout << "=== Informações do Animal Genérico ===" << std::endl;
    animalGenerico.mostrarInfo();
    animalGenerico.fazerSom();

    std::cout << "\n=== Informações do Cachorro ===" << std::endl;
    meuCachorro.mostrarInfo();
    meuCachorro.fazerSom();
    meuCachorro.buscarBolinha();

    // Demonstrando polimorfismo com ponteiro
    std::cout << "\n=== Polimorfismo ===" << std::endl;
    Animal* ptrAnimal = &meuCachorro;
    ptrAnimal->fazerSom();  // Chama o método da classe derivada

    return 0;
}
