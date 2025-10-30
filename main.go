package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func main() {
	// Cria um canal para comunicação entre goroutines
	ch := make(chan string)

	// Goroutine que envia mensagens para o canal
	go func() {
		defer close(ch) // Fecha o canal quando a função terminar
		
		// Envia algumas mensagens para o canal
		for i := 1; i <= 5; i++ {
			message := fmt.Sprintf("Mensagem %d de uma goroutine", i)
			ch <- message
			time.Sleep(100 * time.Millisecond) // Pequeno delay para simular processamento
		}
	}()

	// Gera um nome de arquivo aleatório
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("arquivo_%d.txt", rand.Intn(10000))
	
	// Cria o arquivo para escrita
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Erro ao criar arquivo: %v\n", err)
		return
	}
	defer file.Close()

	// Recebe mensagens do canal e escreve no arquivo
	for message := range ch {
		fmt.Printf("Recebido: %s\n", message)
		
		// Escreve no arquivo
		_, err := file.WriteString(message + "\n")
		if err != nil {
			fmt.Printf("Erro ao escrever no arquivo: %v\n", err)
			return
		}
	}

	fmt.Printf("Dados salvos no arquivo: %s\n", filename)
}