#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    
    // 生成随机数作为文件名
    std::uniform_int_distribution<int> distribution(100000, 999999);
    int randomNum = distribution(generator);
    
    return "swap_output_" + std::to_string(randomNum) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string fileName = generateRandomFileName(".txt");
    
    // 打开文件并写入交换后的值
    std::ofstream file(fileName);
    if (file.is_open()) {
        if (!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "Value A after swap: " << a << std::endl;
        file << "Value B after swap: " << b << std::endl;
        file.close();
        std::cout << "Values saved to file: " << fileName << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << fileName << " for writing." << std::endl;
    }
}

// 演示函数
int main() {
    // 测试整数
    int intA = 10, intB = 20;
    std::cout << "Before swap - Integers: A=" << intA << ", B=" << intB << std::endl;
    saveSwapToFile(intA, intB, "Integer swap example");
    std::cout << "After swap - Integers: A=" << intA << ", B=" << intB << std::endl << std::endl;

    // 测试浮点数
    double doubleA = 3.14, doubleB = 2.71;
    std::cout << "Before swap - Doubles: A=" << doubleA << ", B=" << doubleB << std::endl;
    saveSwapToFile(doubleA, doubleB, "Double swap example");
    std::cout << "After swap - Doubles: A=" << doubleA << ", B=" << doubleB << std::endl << std::endl;

    // 测试字符串
    std::string strA = "Hello", strB = "World";
    std::cout << "Before swap - Strings: A=" << strA << ", B=" << strB << std::endl;
    saveSwapToFile(strA, strB, "String swap example");
    std::cout << "After swap - Strings: A=" << strA << ", B=" << strB << std::endl;

    return 0;
}