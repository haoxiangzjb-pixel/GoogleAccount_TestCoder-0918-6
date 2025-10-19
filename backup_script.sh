#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Ошибка: файл $original_file не существует"
    exit 1
fi

# Генерируем случайное имя для резервной копии
backup_name=$(mktemp --dry-run --suffix=.bak)

# Создаем резервную копию
cp "$original_file" "$backup_name"

echo "Резервная копия создана: $backup_name"