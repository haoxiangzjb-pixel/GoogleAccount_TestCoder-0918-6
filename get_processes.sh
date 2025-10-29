#!/bin/bash
# Получаем список процессов и сохраняем в файл со случайным именем

# Генерируем случайное имя файла
random_filename="processes_$(date +%s)_$RANDOM.txt"

# Получаем список процессов и сохраняем в файл
ps aux > "$random_filename"

echo "Список процессов сохранен в файл: $random_filename"