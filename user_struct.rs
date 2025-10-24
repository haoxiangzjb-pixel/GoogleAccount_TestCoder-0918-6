// Определение структуры User в Rust
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры
fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    // Здесь могла бы быть логика для сохранения в файл
    println!("Создан пользователь: {}, возраст: {}", user.name, user.age);
}