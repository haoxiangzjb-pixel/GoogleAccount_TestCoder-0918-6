// Groovy closure for filtering a list with random filename
def createFilter = { Closure condition ->
    return { List list -> list.findAll(condition) }
}

// Alternative implementation as a direct closure
def filterList = { List inputList, Closure filterCondition ->
    inputList.findAll(filterCondition)
}

// Example usage of the closure
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]

// Filter even numbers
def evenFilter = { it % 2 == 0 }
def evenNumbers = filterList(numbers, evenFilter)
println "Even numbers: ${evenNumbers}"

// Filter numbers greater than 5
def greaterThanFive = filterList(numbers) { num -> num > 5 }
println "Numbers greater than 5: ${greaterThanFive}"

// Filter strings by length
def words = ["Groovy", "closure", "filter", "list", "programming", "code"]
def longWords = filterList(words) { it.length() > 5 }
println "Words with length > 5: ${longWords}"

// Return the main closure function
return filterList