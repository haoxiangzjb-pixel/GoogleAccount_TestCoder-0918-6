use serde::{Deserialize, Serialize};
use std::fs::File;
use std::io::Write;
use rand::Rng;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.json", rng.gen::<u32>());
    
    // Сохраняем структуру в файл в формате JSON
    let json_data = serde_json::to_string(&user).expect("Ошибка сериализации");
    let mut file = File::create(&random_filename).expect("Ошибка создания файла");
    file.write_all(json_data.as_bytes()).expect("Ошибка записи в файл");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}

// Для использования serde и serde_json нужно добавить зависимости в Cargo.toml
// serde = { version = "1.0", features = ["derive"] }
// serde_json = "1.0"
// rand = "0.8"