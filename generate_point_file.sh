#!/bin/bash

# Генерация случайного имени файла
random_filename=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 16 | head -n 1).txt

# Создание файла с информацией о точке
echo "Point: x=3.5, y=7.2" > "$random_filename"

echo "Создан файл: $random_filename"