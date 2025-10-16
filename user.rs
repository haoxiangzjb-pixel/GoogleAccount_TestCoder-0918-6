use std::time::{SystemTime, UNIX_EPOCH};

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем "случайное" имя файла на основе текущего времени
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время раньше эпохи");
    let random_filename = format!("user_data_{}.txt", duration.as_secs());
    
    // Сохраняем данные в файл
    std::fs::write(&random_filename, format!("{:?}", user)).expect("Не удалось записать в файл");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}