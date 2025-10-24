use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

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

    // Генерируем "случайное" имя файла на основе текущего времени
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Ошибка при получении времени");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_nanos());
    
    // Сохраняем структуру в файл в простом текстовом формате
    let mut file = File::create(&random_filename).expect("Ошибка создания файла");
    writeln!(file, "Name: {}", user.name).expect("Ошибка записи имени");
    writeln!(file, "Age: {}", user.age).expect("Ошибка записи возраста");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}