# Dart 网络数据获取程序

这个Dart程序包含一个异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart` - 主程序文件，包含异步函数实现
- `pubspec.yaml` - 项目配置文件，定义了依赖项

## 功能特点

1. 异步获取网络数据
2. 生成随机文件名（10个字符长度）
3. 将获取的数据保存到随机命名的.dart文件中
4. 错误处理机制

## 使用方法

1. 安装Dart SDK
2. 在项目目录中运行 `dart pub get` 安装依赖
3. 运行程序：`dart network_data_fetcher.dart`

## 依赖项

此程序使用了 `http` 包来处理HTTP请求。在实际使用中，需要在 `pubspec.yaml` 中添加：

```yaml
dependencies:
  http: ^0.13.5
```

## 主要函数

`fetchAndSaveNetworkData(String url)` - 异步获取指定URL的数据并保存到随机命名的.dart文件中

`_generateRandomFileName()` - 生成随机文件名