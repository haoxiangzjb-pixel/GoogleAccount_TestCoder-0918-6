import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] 是要获取数据的网络地址
/// [directory] 是保存文件的目录，默认为当前目录
/// 返回保存的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    // 导入http包获取数据（这里模拟网络请求）
    // 在实际使用中，您需要添加 http: 依赖到 pubspec.yaml
    print('Fetching data from: $url');
    
    // 模拟网络请求 - 在实际实现中，您需要使用 http 包
    // final response = await http.get(Uri.parse(url));
    // if (response.statusCode == 200) {
    //   final data = response.body;
    // } else {
    //   throw Exception('Failed to load data: ${response.statusCode}');
    // }
    
    // 这里我们模拟获取一些数据
    final mockData = {
      'status': 'success',
      'data': 'Sample network data fetched at ${DateTime.now()}',
      'url': url,
      'timestamp': DateTime.now().toIso8601String(),
    };
    
    final data = jsonEncode(mockData);
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'network_data_${random.nextInt(1000000)}.dart';
    final filePath = '$directory/$randomFileName';
    
    // 创建文件并写入数据
    final file = File(filePath);
    await file.writeAsString(data);
    
    print('Data saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error fetching or saving network data: $e');
    rethrow;
  }
}

/// 使用 http 包的真实实现（需要添加 http 依赖）
/// 
/// 首先在 pubspec.yaml 中添加:
/// dependencies:
///   http: ^0.13.5
/// 
/*
Future<String> fetchAndSaveNetworkDataWithHttp(String url, {String directory = '.'}) async {
  try {
    import 'package:http/http.dart' as http;
    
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
*/

void main() async {
  // 示例使用
  try {
    final savedFilePath = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('Successfully saved network data to: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save network data: $e');
  }
}