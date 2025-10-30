# Dart 网络数据获取和保存工具

这个项目包含一个异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `main.dart`: 主程序文件，包含完整的网络请求和文件保存功能
- `network_data_saver.dart`: 包含网络数据获取函数的备选实现
- `pubspec.yaml`: Dart项目的依赖配置文件

## 功能特点

1. **异步网络请求**: 使用`http`包进行网络请求
2. **随机文件命名**: 生成随机数字后缀的.dart文件名
3. **错误处理**: 包含完整的异常处理机制
4. **灵活配置**: 可指定保存目录

## 使用方法

1. 首先确保安装了Dart SDK
2. 安装依赖:
   ```bash
   dart pub get
   ```
3. 运行程序:
   ```bash
   dart main.dart
   ```

## 代码说明

`fetchAndSaveNetworkData`函数接收一个URL参数，异步获取该URL的数据，并将内容保存到随机命名的.dart文件中。文件名格式为`network_data_[随机数].dart`。

该实现包含:
- 网络请求错误处理
- 文件写入操作
- 随机文件名生成
- 成功/失败状态输出

## 依赖

- `http`: 用于网络请求
- 标准库: `dart:convert`, `dart:io`, `dart:math`

## 示例

程序会从示例API获取数据并保存到随机命名的文件中，例如 `network_data_123456.dart`。