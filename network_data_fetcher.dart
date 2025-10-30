import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File('/workspace/$randomFileName');
    await file.writeAsString(responseBody);
    
    print('Data successfully saved to ${file.path}');
    return file.path;
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)])
      .join('');
  
  return '${randomString}.dart';
}

/// 使用示例
void main() async {
  // 示例URL - 在实际使用中替换为真实URL
  String url = 'https://httpbin.org/json'; // 这是一个测试API
  
  try {
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}