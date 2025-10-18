import random
import string

# Определение класса, аналогичного структуре Rust
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра класса User
user = User("Иван", 30)

# Генерация случайного имени файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".txt"

# Сохранение данных в файл
with open(random_filename, 'w', encoding='utf-8') as file:
    file.write(f"Имя: {user.name}\n")
    file.write(f"Возраст: {user.age}\n")

print(f"Данные пользователя сохранены в файл: {random_filename}")
print(f"Пользователь: {user.name}, возраст: {user.age}")