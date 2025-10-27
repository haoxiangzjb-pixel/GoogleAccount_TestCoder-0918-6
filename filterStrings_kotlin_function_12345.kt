/**
 * Filters a list of strings based on a given predicate
 * @param strings The input list of strings to filter
 * @param predicate A function that takes a string and returns a boolean
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage:
fun main() {
    val inputStrings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that start with 'a'
    val filteredByA = filterStrings(inputStrings) { it.startsWith('a') }
    println("Strings starting with 'a': $filteredByA")
    
    // Filter strings with length greater than 5
    val filteredByLength = filterStrings(inputStrings) { it.length > 5 }
    println("Strings with length > 5: $filteredByLength")
    
    // Filter strings containing 'e'
    val filteredByE = filterStrings(inputStrings) { it.contains('e') }
    println("Strings containing 'e': $filteredByE")
}