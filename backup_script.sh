#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

# Получаем имя файла из аргумента
original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Файл $original_file не существует"
    exit 1
fi

# Генерируем случайное имя файла
random_name=$(openssl rand -hex 8)

# Создаем резервную копию с случайным именем
cp "$original_file" "$random_name"

echo "Резервная копия создана: $random_name"