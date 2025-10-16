/**
 * Функция для фильтрации списка строк.
 * Оставляет только строки, которые:
 * - не пустые
 * - начинаются с заглавной буквы
 */
fun filterStrings(strings: List<String>): List<String> {
    return strings.filter { it.isNotEmpty() && it[0].isUpperCase() }
}

// Пример использования
fun main() {
    val inputList = listOf("Hello", "world", "Kotlin", "", "Programming", "code", "Example")
    val filteredList = filterStrings(inputList)
    println(filteredList) // Вывод: [Hello, Kotlin, Programming, Example]
}