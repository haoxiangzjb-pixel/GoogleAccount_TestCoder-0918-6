import kotlinx.coroutines.*
import java.io.*
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

/**
 * 使用Kotlin协程发起网络请求的示例
 * 这个版本使用Java标准库进行HTTP请求，不依赖额外的网络库
 */
suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
    val connection = URL(url).openConnection() as HttpURLConnection
    try {
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        if (responseCode == HttpURLConnection.HTTP_OK) {
            val inputStream = connection.inputStream
            inputStream.bufferedReader().use { it.readText() }
        } else {
            throw Exception("HTTP request failed with response code: $responseCode")
        }
    } finally {
        connection.disconnect()
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    for (i in 0 until 10) {
        sb.append(('a'..'z').random())
    }
    return "${sb.toString()}.kt"
}

fun main() = runBlocking {
    println("开始网络请求示例...")
    
    try {
        // 发起网络请求
        val response = async { 
            makeNetworkRequest("https://httpbin.org/get") 
        }
        
        println("请求中...")
        val result = response.await()
        println("请求成功！响应长度: ${result.length} 字符")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        println("生成的随机文件名: $randomFileName")
        
        // 将响应内容保存到随机命名的.kt文件中
        val file = java.io.File(randomFileName)
        file.writeText("// 网络请求响应结果\nval response = \"\"\"$result\"\"\"")
        
        println("已将响应保存到文件: $randomFileName")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
    
    println("程序结束")
}