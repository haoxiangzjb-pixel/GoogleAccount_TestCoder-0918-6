import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    delay(1000) // 模拟网络延迟
    return "网络请求结果: 成功获取数据"
}

// 保存内容到随机命名的.kt文件
fun saveToRandomFile(content: String) {
    val random = Random()
    val fileName = "random_file_${random.nextInt(100000)}.kt"
    val file = File(fileName)
    file.writeText(content)
    println("内容已保存到: $fileName")
}

fun main() = runBlocking {
    println("开始网络请求...")
    
    // 使用协程发起网络请求
    val result = withContext(Dispatchers.IO) {
        performNetworkRequest()
    }
    
    println("请求完成: $result")
    
    // 将结果保存到随机命名的.kt文件
    val fileContent = """
        // 网络请求结果
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println(getNetworkResult())
        }
    """.trimIndent()
    
    saveToRandomFile(fileContent)
}