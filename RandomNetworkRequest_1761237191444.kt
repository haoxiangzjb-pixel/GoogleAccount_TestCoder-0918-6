import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestExample {
    
    /**
     * 使用协程发起HTTP GET请求
     */
    suspend fun fetchNetworkData(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection()
            connection.connect()
            connection.getInputStream().bufferedReader().readText()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 执行网络请求并保存结果
     */
    suspend fun executeRequestAndSave(url: String) {
        println("开始发起网络请求到: $url")
        
        val result = fetchNetworkData(url)
        
        // 生成随机文件名
        val randomFileName = "NetworkResult_${System.currentTimeMillis()}.txt"
        val resultFile = File(randomFileName)
        
        resultFile.writeText("URL: $url\n\nResponse:\n$result")
        
        println("网络请求完成，结果已保存到: $randomFileName")
        println("响应内容预览: ${result.take(100)}...")
    }
}

/**
 * 主函数 - 演示如何使用协程发起网络请求
 */
suspend fun main() {
    val example = NetworkRequestExample()
    
    // 示例URL - 可以替换为任何有效的URL
    val urls = listOf(
        "https://httpbin.org/get",
        "https://api.github.com/users/octocat",
        "https://jsonplaceholder.typicode.com/posts/1"
    )
    
    // 并发发起多个网络请求
    val jobs = urls.map { url ->
        GlobalScope.async {
            example.executeRequestAndSave(url)
        }
    }
    
    // 等待所有请求完成
    jobs.forEach { it.await() }
    
    println("所有网络请求已完成")
}

// 如果你想要更高级的网络请求，可以使用OkHttp与协程结合
class AdvancedNetworkRequest {
    suspend fun fetchWithOkHttp(url: String): String = withContext(Dispatchers.IO) {
        // 这里是一个示例，实际使用时需要添加OkHttp依赖
        /*
        val client = OkHttpClient()
        val request = Request.Builder().url(url).build()
        
        return@withContext client.newCall(request).execute().use { response ->
            response.body()?.string() ?: "Empty response body"
        }
        */
        
        // 模拟OkHttp请求
        println("模拟使用OkHttp发起请求到: $url")
        "Simulated response for $url"
    }
}