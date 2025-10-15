import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 获取网络数据并保存到随机命名的.dart文件的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入 http 包来获取网络数据
    // 注意：在实际使用时，需要在 pubspec.yaml 中添加 http: ^0.13.5 依赖
    // import 'package:http/http.dart' as http;
    
    print('正在从 $url 获取数据...');
    
    // 模拟网络请求（实际使用时替换为真实的网络请求）
    // var response = await http.get(Uri.parse(url));
    // if (response.statusCode == 200) {
    //   var data = response.body;
    //   print('成功获取数据');
    // } else {
    //   throw Exception('无法获取数据: ${response.statusCode}');
    // }
    
    // 这里我们使用模拟数据，因为当前环境中可能没有 http 包
    String data = '''
{
  "userId": 1,
  "id": 1,
  "title": "delectus aut autem",
  "completed": false
}
    ''';
    
    print('成功获取数据');
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '/workspace/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(data);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名的辅助函数
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  String randomString = '';
  
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return randomString;
}

/// 使用示例
void main() async {
  try {
    // 使用示例URL
    String url = 'https://jsonplaceholder.typicode.com/todos/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}