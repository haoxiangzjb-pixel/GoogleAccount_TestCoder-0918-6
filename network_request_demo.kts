import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数，使用协程
suspend fun fetchNetworkData(): String {
    println("发起网络请求...")
    delay(2000) // 模拟网络延迟
    
    // 模拟从网络获取的数据
    return """
        {
            "userId": 1,
            "id": 1,
            "title": "网络请求示例标题",
            "completed": false,
            "timestamp": "${Date()}"
        }
    """.trimIndent()
}

// 将数据保存到随机命名的.kt文件的函数
fun saveToRandomKtFile(content: String) {
    val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("数据已保存到文件: $randomFileName")
    println("文件内容预览:")
    println(content.take(200) + if (content.length > 200) "..." else "")
}

// 主函数
println("开始演示使用Kotlin协程发起网络请求")

runBlocking {
    try {
        val networkResponse = withTimeout(10000) { // 10秒超时
            fetchNetworkData()
        }
        
        val fileContent = """
            // 通过协程获取的网络数据
            val networkData = ${networkResponse.replace("\n", "\n            ")}
            
            fun getNetworkData(): String {
                return ${networkResponse.replace("\n", "\n                ").replace("\"", "\\\"")}
            }
            
            fun main() {
                println("网络数据: $networkData")
            }
        """.trimIndent()
        
        saveToRandomKtFile(fileContent)
        println("\n操作完成！")
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}