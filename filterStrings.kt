fun filterStrings(inputList: List<String>, filterPredicate: (String) -> Boolean): List<String> {
    return inputList.filter(filterPredicate)
}

// Example usage
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    val filtered = filterStrings(strings) { it.length > 5 }
    println(filtered) // Output: [banana, cherry, elderberry]
}