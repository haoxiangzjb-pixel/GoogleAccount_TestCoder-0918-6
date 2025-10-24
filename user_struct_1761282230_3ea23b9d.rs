// Определение структуры User
struct User {
    name: String,
    age: u32,
}

// Создание экземпляра структуры
fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    // В реальной программе можно использовать сериализацию для сохранения в файл
    // let serialized = serde_json::to_string(&user).unwrap();
    // std::fs::write("user_data.json", serialized);
}
