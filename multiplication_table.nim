proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения n x n
  # Вывод заголовка
  stdout.write "   |"
  for j in 1..n:
    stdout.write align($j, 4)
  stdout.write "\n"
  stdout.write "---+" & repeat("-", n * 4) & "\n"

  # Вывод строк таблицы
  for i in 1..n:
    stdout.write align($i, 3) & "|"
    for j in 1..n:
      stdout.write align($(i * j), 4)
    stdout.write "\n"

# Пример использования
printMultiplicationTable(10)