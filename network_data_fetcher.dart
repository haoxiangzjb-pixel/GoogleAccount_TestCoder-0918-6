import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// 
/// [url] - 要获取数据的URL
/// [directory] - 保存文件的目录，默认为当前工作目录
/// 返回生成的文件名
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 获取网络数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      print('成功获取数据，状态码: ${response.statusCode}');
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到: $filePath');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  // 生成随机长度的字符串 (8-16个字符)
  int length = random.nextInt(9) + 8; // 8-16之间的随机数
  String randomString = '';
  
  for (int i = 0; i < length; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}_data.dart';
}

/// 主函数 - 演示如何使用异步函数
void main() async {
  // 示例URL - 使用一个公开的API来测试
  String apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(apiUrl);
    print('操作完成！数据已保存到文件: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
  
  // 另一个示例 - 获取GitHub API数据
  try {
    String githubApiUrl = 'https://api.github.com/users/octocat';
    String fileName = await fetchAndSaveNetworkData(githubApiUrl);
    print('GitHub API数据已保存到文件: $fileName');
  } catch (e) {
    print('GitHub API操作失败: $e');
  }
}