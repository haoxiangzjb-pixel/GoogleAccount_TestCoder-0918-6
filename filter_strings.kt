fun filterStrings(list: List<String>, predicate: (String) -> Boolean): List<String> {
    return list.filter(predicate)
}

fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming")
    val filtered = filterStrings(strings) { it.length > 5 }
    println(filtered) // Output: [kotlin, programming]
}