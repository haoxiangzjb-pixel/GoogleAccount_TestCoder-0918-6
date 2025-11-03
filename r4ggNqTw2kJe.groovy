// Groovy closure for filtering a list
def createFilter = { condition ->
    return { list ->
        return list.findAll(condition)
    }
}

// Alternative direct closure approach
def filterList = { list, predicate ->
    list.findAll(predicate)
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Using the closure that returns another closure
def greaterThanFive = createFilter { it > 5 }
def filteredNumbers = greaterThanFive(numbers)
println "Numbers greater than 5: ${filteredNumbers}"

// Using the direct closure approach
def evenNumbers = filterList(numbers) { it % 2 == 0 }
println "Even numbers: ${evenNumbers}"

def words = ["apple", "banana", "cherry", "date", "elderberry", "fig"]
def longWords = filterList(words) { it.length() > 5 }
println "Words with length > 5: ${longWords}"

def shortWords = createFilter { it.length() < 5 }(words)
println "Words with length < 5: ${shortWords}"