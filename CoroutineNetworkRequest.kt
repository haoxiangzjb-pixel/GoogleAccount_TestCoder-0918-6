import kotlinx.coroutines.*
import java.net.URL
import java.io.File
import kotlin.random.Random

/**
 * 使用 Kotlin 协程发起网络请求并保存到随机命名的 .kt 文件中
 */

// 数据类表示网络响应
data class NetworkResponse(
    val userId: Int,
    val id: Int,
    val title: String,
    val body: String
)

// 简单的 JSON 解析器（避免外部依赖）
fun parseJsonToJsonic(json: String): List<NetworkResponse> {
    val results = mutableListOf<NetworkResponse>()
    
    // 简化解析：提取每个对象的字段
    val pattern = Regex("""\{\s*"userId"\s*:\s*(\d+)\s*,\s*"id"\s*:\s*(\d+)\s*,\s*"title"\s*:\s*"([^"]*)"\s*,\s*"body"\s*:\s*"([^"]*)"\s*\}""")
    
    pattern.findAll(json).forEach { match ->
        results.add(
            NetworkResponse(
                userId = match.groupValues[1].toInt(),
                id = match.groupValues[2].toInt(),
                title = match.groupValues[3],
                body = match.groupValues[4]
            )
        )
    }
    
    return results
}

// 发起网络请求的协程函数
suspend fun fetchDataFromApi(): String = withContext(Dispatchers.IO) {
    val url = URL("https://jsonplaceholder.typicode.com/posts")
    val connection = url.openConnection()
    
    connection.apply {
        connectTimeout = 5000
        readTimeout = 5000
        setRequestProperty("Accept", "application/json")
    }
    
    connection.inputStream.use { input ->
        input.bufferedReader().readText()
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val length = Random.nextInt(8, 16)
    return (1..length)
        .map { chars[Random.nextInt(chars.length)] }
        .joinToString("") + ".kt"
}

// 保存数据到文件
fun saveToFile(content: String, filename: String): File {
    val file = File(filename)
    file.writeText(content)
    return file
}

// 主函数
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 启动协程获取数据
        val responseData = fetchDataFromApi()
        println("成功获取数据，长度：${responseData.length} 字符")
        
        // 解析 JSON 数据
        val posts = parseJsonToJsonic(responseData)
        println("解析到 ${posts.size} 条记录")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        println("生成的随机文件名：$randomFileName")
        
        // 构建要保存的 Kotlin 代码内容
        val ktContent = buildString {
            appendLine("// 自动生成的 Kotlin 文件 - ${java.util.Date()}")
            appendLine("// 数据来源：https://jsonplaceholder.typicode.com/posts")
            appendLine()
            appendLine("data class Post(")
            appendLine("    val userId: Int,")
            appendLine("    val id: Int,")
            appendLine("    val title: String,")
            appendLine("    val body: String")
            appendLine(")")
            appendLine()
            appendLine("val posts = listOf(")
            
            posts.take(10).forEachIndexed { index, post ->
                appendLine("    Post(")
                appendLine("        userId = ${post.userId},")
                appendLine("        id = ${post.id},")
                appendLine("        title = \"\"\"${post.title.replace("\"", "\"\"\"")}\"\"\",")
                appendLine("        body = \"\"\"${post.body.replace("\"", "\"\"\"")}\"\"\"")
                appendLine("    ),")
            }
            
            if (posts.size > 10) {
                appendLine("    // ... 共 ${posts.size} 条记录，仅显示前 10 条")
            }
            
            appendLine(")")
        }
        
        // 保存到文件
        val savedFile = saveToFile(ktContent, randomFileName)
        println("文件已保存：${savedFile.absolutePath}")
        println("文件大小：${savedFile.length()} 字节")
        
    } catch (e: Exception) {
        println("发生错误：${e.message}")
        e.printStackTrace()
    }
    
    println("程序执行完毕")
}
