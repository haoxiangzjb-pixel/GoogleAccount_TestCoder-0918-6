#!/usr/bin/env groovy

// Замыкание для фильтрации списка
def filterClosure = { list ->
    // Фильтрация: оставить только четные числа или строки, начинающиеся с 'A'
    return list.findAll { item ->
        if (item instanceof Number) {
            return item % 2 == 0  // Четные числа
        } else if (item instanceof String) {
            return item.startsWith('A')  // Строки, начинающиеся с 'A'
        }
        return false
    }
}

// Пример использования
def mixedList = [1, 2, 3, 4, 'Apple', 'Banana', 'Avocado', 6, 8, 'Orange', 10]
def filteredList = filterClosure(mixedList)

println "Исходный список: ${mixedList}"
println "Отфильтрованный список: ${filteredList}"

// Также можно использовать замыкание как параметр для других функций
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = numbers.findAll(filterClosure)
println "Четные числа из списка: ${evenNumbers.findAll{it % 2 == 0}}"

// Альтернативное замыкание для фильтрации только по числовым значениям
def evenNumberFilter = { number -> number % 2 == 0 }
def onlyNumbers = [1, 2, 3, 4, 5, 6]
def evenOnly = onlyNumbers.findAll(evenNumberFilter)
println "Только четные числа: ${evenOnly}"