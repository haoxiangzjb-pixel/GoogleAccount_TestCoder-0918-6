import psutil
import random
import string

# Получаем список процессов
processes = psutil.process_iter(['pid', 'name', 'username'])

# Генерируем случайное имя файла
random_filename = "processes_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".txt"

# Сохраняем список процессов в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    for process in processes:
        try:
            f.write(f"PID: {process.info['pid']}, Name: {process.info['name']}, User: {process.info['username']}\n")
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Некоторые процессы могут быть недоступны
            pass

print(f"Список процессов сохранен в файл: {random_filename}")