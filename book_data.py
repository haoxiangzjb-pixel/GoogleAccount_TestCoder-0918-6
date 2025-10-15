import json
import random
import string

# Генерация случайного имени файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'

# Данные о книге
book_data = {
    "title": "The Great Adventure",
    "author": "Jane Doe",
    "year": 2021,
    "genre": "Fiction",
    "pages": 320
}

# Сохранение данных в JSON-файл
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as file:
    json.dump(book_data, file, ensure_ascii=False, indent=4)

print(f"Файл сохранён как: {random_filename}")