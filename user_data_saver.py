import random
import string

class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

def generate_random_filename():
    """Генерирует случайное имя файла"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"user_data_{random_string}.txt"

def save_user_to_file(user):
    """Сохраняет данные пользователя в файл со случайным именем"""
    filename = generate_random_filename()
    
    with open(filename, 'w', encoding='utf-8') as file:
        file.write(f"Имя: {user.name}\n")
        file.write(f"Возраст: {user.age}\n")
    
    print(f"Данные пользователя сохранены в файл: {filename}")
    return filename

# Создаем экземпляр класса User
user = User("Alice", 30)

# Сохраняем данные в файл со случайным именем
save_user_to_file(user)