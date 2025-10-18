// Замыкание для фильтрации списка
def filterClosure = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenFilter = filterClosure { it % 2 == 0 }
def result = evenFilter(numbers)

println "Original list: $numbers"
println "Filtered (even numbers): $result"