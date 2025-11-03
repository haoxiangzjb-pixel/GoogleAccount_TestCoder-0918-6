use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Definindo um enum de exemplo
#[derive(Debug)]
enum Status {
    Pending,
    Processing,
    Completed(String),
    Error { code: u32, message: String },
}

fn main() {
    // Exemplo de diferentes valores do enum
    let statuses = vec![
        Status::Pending,
        Status::Processing,
        Status::Completed("Tarefa finalizada com sucesso".to_string()),
        Status::Error { code: 404, message: "Item não encontrado".to_string() },
    ];

    // Processar cada status usando match e criar uma string com os resultados
    let mut output = String::new();
    output.push_str("Resultados do processamento de status:\n\n");

    for (i, status) in statuses.iter().enumerate() {
        output.push_str(&format!("Status {}: ", i + 1));
        
        // Usando match para lidar com diferentes valores do enum
        match status {
            Status::Pending => {
                output.push_str("Aguardando processamento\n");
            },
            Status::Processing => {
                output.push_str("Em processamento\n");
            },
            Status::Completed(message) => {
                output.push_str(&format!("Concluído: {}\n", message));
            },
            Status::Error { code, message } => {
                output.push_str(&format!("Erro {}: {}\n", code, message));
            },
        }
    }

    // Gerar um nome de arquivo aleatório baseado no timestamp
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Tempo deve ser após o Unix Epoch")
        .as_nanos();
    
    let filename = format!("saida_aleatoria_{}.txt", timestamp);
    
    // Salvar o conteúdo no arquivo
    let mut file = File::create(&filename)
        .expect("Falha ao criar o arquivo");
    
    file.write_all(output.as_bytes())
        .expect("Falha ao escrever no arquivo");
    
    println!("Conteúdo salvo no arquivo: {}", filename);
    println!("{}", output);
}