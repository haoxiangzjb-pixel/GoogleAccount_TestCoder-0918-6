// Определение структуры User с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра и сохранения в файл
// (в реальной программе потребуется использовать serde или другие методы сериализации)
fn main() {
    let user = User {
        name: "John Doe".to_string(),
        age: 30,
    };
    
    println!("Создана структура User:");
    println!("Имя: {}", user.name);
    println!("Возраст: {}", user.age);
}