use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры User
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем "случайное" имя файла на основе текущего времени
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Ошибка при получении времени");
    let random_filename = format!("user_rust_{}.txt", since_the_epoch.as_nanos());
    
    // Открываем файл для записи
    let mut file = File::create(&random_filename)?;
    
    // Записываем данные структуры в файл
    writeln!(file, "User {{")?;
    writeln!(file, "    name: \"{}\",", user.name)?;
    writeln!(file, "    age: {},", user.age)?;
    writeln!(file, "}}")?;
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
    Ok(())
}