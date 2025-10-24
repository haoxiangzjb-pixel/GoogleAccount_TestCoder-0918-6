import kotlinx.coroutines.*
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

// 使用协程发起网络请求
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            val url = URL("https://httpbin.org/get")
            val connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "KotlinCoroutineClient/1.0")
            
            val responseCode = connection.responseCode
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val inputStream = connection.inputStream
                inputStream.bufferedReader().readText()
            } else {
                """{"error": "HTTP Error $responseCode", "status": "failed"}"""
            }.also {
                connection.disconnect()
            }
        } catch (e: Exception) {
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