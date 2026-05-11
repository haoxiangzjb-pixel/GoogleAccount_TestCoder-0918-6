import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.UUID;

public class ExcecaoEmArquivo {
    
    public static void main(String[] args) {
        try {
            // Lançar uma exceção propositalmente
            lancarExcecao();
        } catch (Exception e) {
            // Capturar a exceção e salvar em arquivo com nome aleatório
            salvarExcecaoEmArquivo(e);
        }
    }
    
    private static void lancarExcecao() throws Exception {
        // Lançando uma exceção IllegalArgumentException
        throw new IllegalArgumentException("Esta é uma exceção de exemplo para demonstração");
    }
    
    private static void salvarExcecaoEmArquivo(Exception excecao) {
        // Gerar nome aleatório para o arquivo usando UUID
        String nomeArquivo = "excecao_" + UUID.randomUUID().toString() + ".txt";
        
        try (PrintWriter writer = new PrintWriter(new FileWriter(nomeArquivo))) {
            // Escrever informações da exceção no arquivo
            writer.println("=== Relatório da Exceção ===");
            writer.println("Arquivo gerado: " + nomeArquivo);
            writer.println("Data/Hora: " + new java.util.Date());
            writer.println();
            writer.println("Tipo da Exceção: " + excecao.getClass().getName());
            writer.println("Mensagem: " + excecao.getMessage());
            writer.println();
            writer.println("=== Stack Trace ===");
            excecao.printStackTrace(writer);
            
            System.out.println("Exceção salva com sucesso no arquivo: " + nomeArquivo);
        } catch (IOException e) {
            System.err.println("Erro ao salvar exceção em arquivo: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
