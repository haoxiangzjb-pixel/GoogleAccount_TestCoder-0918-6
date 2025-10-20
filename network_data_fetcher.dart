import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave(String url) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      final random = Random();
      final randomFileName = 'data_${random.nextInt(1000000)}.dart';
      
      // 创建文件并写入数据
      final file = File(randomFileName);
      await file.writeAsString(response.body);
      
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
/// 
void main() async {
  // 示例使用
  // 请注意：在实际使用中，您需要一个有效的URL
  try {
    // 使用示例URL进行测试
    String fileName = await fetchNetworkDataAndSave('https://httpbin.org/json');
    print('成功获取数据并保存到: $fileName');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}