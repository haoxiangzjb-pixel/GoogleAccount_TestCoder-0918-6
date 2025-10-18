// 网络请求返回的数据
class NetworkResponse {
    val status = "success"
    val data = "Sample data from network request"
    val timestamp = "1760762146116"
}

fun processNetworkData(): String {
    val response = NetworkResponse()
    return "Status: ${response.status}, Data: ${response.data}, Time: ${response.timestamp}"
}
