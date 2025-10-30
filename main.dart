import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] 是要获取数据的网络地址
/// [directory] 是保存文件的目录，默认为当前目录
/// 返回保存的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('Fetching data from: $url');
    
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      final data = response.body;
      
      // 生成随机文件名
      final random = Random();
      final randomFileName = 'network_data_${random.nextInt(1000000)}.dart';
      final filePath = '$directory/$randomFileName';
      
      // 创建文件并写入数据
      final file = File(filePath);
      await file.writeAsString(data);
      
      print('Data saved to: $filePath');
      return filePath;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error fetching or saving network data: $e');
    rethrow;
  }
}

void main() async {
  // 示例使用
  try {
    final savedFilePath = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('Successfully saved network data to: $savedFilePath');
    
    // 验证文件是否创建
    final file = File(savedFilePath);
    if (await file.exists()) {
      print('File exists and contains ${await file.length()} bytes');
    }
  } catch (e) {
    print('Failed to fetch and save network data: $e');
  }
}