#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间作为基础生成随机文件名
    auto now = std::time(nullptr);
    char time_str[100];
    std::strftime(time_str, sizeof(time_str), "%Y%m%d_%H%M%S", std::localtime(&now));
    
    return std::string("swap_data_") + time_str + "_" + std::to_string(dis(gen)) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapResultToFile(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 将交换后的值写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result Data\n";
        file << "==================\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file << "Timestamp: " << std::time(nullptr) << "\n";
        file.close();
        
        std::cout << "Swap result saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 重载版本，允许先保存当前值，然后交换并再次保存
template<typename T>
void saveSwapToFileWithBeforeAfter(T a, T b, const std::string& description = "") {
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 将交换前的值写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Operation Log\n";
        file << "==================\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Before swap:\n";
        file << "  Value 1: " << a << "\n";
        file << "  Value 2: " << b << "\n";
        
        // 执行交换
        swapValues(a, b);
        
        file << "\nAfter swap:\n";
        file << "  Value 1: " << a << "\n";
        file << "  Value 2: " << b << "\n";
        file << "Timestamp: " << std::time(nullptr) << "\n";
        file.close();
        
        std::cout << "Swap operation details saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    std::cout << "C++ Template Swap Function with File Saving\n";
    std::cout << "============================================\n";
    
    // 示例1：交换整数
    int x = 10, y = 20;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    saveSwapResultToFile(x, y, "Integer swap example");
    std::cout << "After swap in function: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例2：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    saveSwapToFileWithBeforeAfter(a, b, "Double swap example with before/after");
    std::cout << "Note: Original variables not modified in this example\n" << std::endl;
    
    // 示例3：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Original values: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveSwapResultToFile(str1, str2, "String swap example");
    std::cout << "After swap in function: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}