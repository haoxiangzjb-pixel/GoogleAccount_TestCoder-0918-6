import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求
suspend fun performNetworkRequest(): String {
    delay(1000) // 模拟网络延迟
    return "{\n  \"userId\": 1,\n  \"id\": 1,\n  \"title\": \"delectus aut autem\",\n  \"completed\": false\n}"
}

fun main() = runBlocking {
    // 执行网络请求
    val response = withTimeoutOrNull(5000) { // 设置5秒超时
        performNetworkRequest()
    }

    if (response != null) {
        // 生成随机文件名并保存响应
        val randomFileName = "response_${UUID.randomUUID()}.json"
        File(randomFileName).writeText(response)
        println("Response saved to $randomFileName")
        
        // 创建包含网络请求代码的随机命名Kotlin文件
        val ktFileName = "NetworkRequest_${UUID.randomUUID()}.kt"
        val ktContent = """// Generated Kotlin file with network request code
import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求
suspend fun performNetworkRequest(): String {
    delay(1000) // 模拟网络延迟
    return "{\\"userId\\": 1,\\n  \\"id\\": 1,\\n  \\"title\\": \\"delectus aut autem\\",\\n  \\"completed\\": false\\n}"
}

fun main() = runBlocking {
    // 执行网络请求
    val response = withTimeoutOrNull(5000) { // 设置5秒超时
        performNetworkRequest()
    }

    if (response != null) {
        // 生成随机文件名并保存响应
        val randomFileName = \\"$randomFileName\\"
        File(randomFileName).writeText(response)
        println(\\"Response saved to $randomFileName\\")
    } else {
        println(\\"Request timed out\\")
    }
}
"""
        File(ktFileName).writeText(ktContent)
        println("Kotlin file with network request saved to $ktFileName")
    } else {
        println("Request timed out")
    }
}