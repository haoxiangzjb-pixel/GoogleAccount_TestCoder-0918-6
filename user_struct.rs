use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определяем структуру User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Реализуем метод для создания нового пользователя
impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
    
    // Метод для сохранения пользователя в файл
    fn save_to_file(&self) -> std::io::Result<String> {
        // Генерируем случайное имя файла на основе текущего времени
        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_nanos();
        let filename = format!("user_data_{}.txt", now);
        
        let mut file = File::create(&filename)?;
        writeln!(file, "Имя: {}", self.name)?;
        writeln!(file, "Возраст: {}", self.age)?;
        
        Ok(filename)
    }
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User::new("Алексей".to_string(), 30);
    
    // Сохраняем в файл и выводим имя файла
    match user.save_to_file() {
        Ok(filename) => println!("Данные пользователя сохранены в файл: {}", filename),
        Err(e) => eprintln!("Ошибка при сохранении файла: {}", e),
    }
}