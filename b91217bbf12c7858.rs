// Definição de um enum para demonstrar o uso de match
enum Status {
    Conectado,
    Desconectado,
    EmManutencao,
    Erro(String),
}

// Função que demonstra o uso de match com diferentes valores do enum
fn tratar_status(status: Status) -> String {
    match status {
        Status::Conectado => "Sistema está conectado.".to_string(),
        Status::Desconectado => "Sistema está desconectado.".to_string(),
        Status::EmManutencao => "Sistema em manutenção.".to_string(),
        Status::Erro(mensagem) => format!("Erro detectado: {}", mensagem),
    }
}

// Função principal para demonstrar o uso
fn main() {
    // Testando diferentes valores do enum
    let status1 = Status::Conectado;
    let status2 = Status::Erro("Falha na conexão".to_string());
    let status3 = Status::EmManutencao;

    println!("{}", tratar_status(status1));
    println!("{}", tratar_status(status2));
    println!("{}", tratar_status(status3));
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_match_enum() {
        assert_eq!(tratar_status(Status::Conectado), "Sistema está conectado.");
        assert_eq!(tratar_status(Status::Desconectado), "Sistema está desconectado.");
        assert_eq!(tratar_status(Status::EmManutencao), "Sistema em manutenção.");
        assert_eq!(tratar_status(Status::Erro("Teste".to_string())), "Erro detectado: Teste");
    }
}