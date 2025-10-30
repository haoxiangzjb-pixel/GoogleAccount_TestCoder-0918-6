import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExcecaoAleatoria {
    public static void main(String[] args) {
        try {
            // Simulando uma exceção
            throw new IllegalArgumentException("Esta é uma exceção de exemplo");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            Random random = new Random();
            String nomeArquivo = "excecao_" + random.nextInt(10000) + ".txt";
            
            try (FileWriter writer = new FileWriter(nomeArquivo)) {
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                System.out.println("Exceção salva no arquivo: " + nomeArquivo);
            } catch (IOException ioException) {
                System.out.println("Erro ao salvar a exceção no arquivo: " + ioException.getMessage());
            }
        }
    }
}