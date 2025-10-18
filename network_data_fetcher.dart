import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode == 200) {
      // 读取响应数据
      var responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已保存到文件: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10位随机字符作为文件名
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return 'data_${randomString}.dart';
}

/// 使用示例
Future<void> main() async {
  // 示例：获取JSONPlaceholder API的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('成功获取数据并保存到: $fileName');
    
    // 显示保存的文件内容（前100个字符）
    File file = File(fileName);
    String content = await file.readAsString();
    print('文件内容预览: ${content.length > 100 ? content.substring(0, 100) + '...' : content}');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}