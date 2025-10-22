fun filterStrings(inputList: List<String>, minLength: Int = 3): List<String> {
    return inputList.filter { it.length > minLength }
}

fun main() {
    val strings = listOf("hello", "hi", "kotlin", "code", "a", "function")
    val filtered = filterStrings(strings)
    println("Original: $strings")
    println("Filtered (length > $minLength): $filtered")
}