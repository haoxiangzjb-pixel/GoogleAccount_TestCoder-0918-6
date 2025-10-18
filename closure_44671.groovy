// Замыкание для фильтрации списка
def createFilter = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Фильтр для четных чисел
def evenFilter = createFilter { it % 2 == 0 }
def evenNumbers = evenFilter(numbers)
println "Четные числа: $evenNumbers"

// Фильтр для чисел больше 5
def greaterThanFiveFilter = createFilter { it > 5 }
def numbersGreaterThanFive = greaterThanFiveFilter(numbers)
println "Числа больше 5: $numbersGreaterThanFive"

// Фильтр строк по длине
def strings = ["hello", "world", "Groovy", "closure", "filter"]
def longStringFilter = createFilter { it.length() > 5 }
def longStrings = longStringFilter(strings)
println "Строки длинее 5 символов: $longStrings"
