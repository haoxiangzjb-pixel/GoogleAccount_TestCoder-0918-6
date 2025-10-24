import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

// 使用Ktor客户端发起真实的网络请求
val client = HttpClient {
    expectSuccess = true
}

suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 发起一个HTTP GET请求到JSONPlaceholder API
            val response: HttpResponse = client.get("https://jsonplaceholder.typicode.com/posts/1")
            val responseBody = response.bodyAsText()
            
            // 返回响应内容
            responseBody
        } catch (e: Exception) {
            // 如果请求失败，返回错误信息
            """{"error": "${e.message}", "status": "failed"}"""
        }
    }
}

// 将内容保存到随机命名的.kt文件
fun saveToRandomFile(content: String) {
    val randomFileName = "NetworkResponse_${UUID.randomUUID().toString().replace("-", "").substring(0, 8)}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("Saved network response to: $randomFileName")
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        // 执行网络请求
        val response = performNetworkRequest()
        
        // 创建包含响应内容的Kotlin代码
        val ktFileContent = """
            // 网络请求响应结果
            object NetworkResponse {
                const val RESPONSE = ${response.replace("\n", "\\n").replace("\"", "\\\"")}
                
                fun getResponse(): String {
                    return RESPONSE
                }
            }
            
            fun main() {
                println("网络请求结果:")
                println(NetworkResponse.getResponse())
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        saveToRandomFile(ktFileContent)
        
        println("网络请求完成并已保存到随机命名的.kt文件")
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
}