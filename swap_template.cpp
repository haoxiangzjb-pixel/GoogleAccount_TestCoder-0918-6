#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swap_result(T& a, T& b, const std::string& filename) {
    // 交换值
    swap_values(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Values swapped and saved to: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << std::endl;
    }
}

// 重载版本：先交换再保存
template<typename T>
void save_swap_result_with_original(T a, T b, const std::string& filename) {
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    
    // 交换值（使用副本，不影响原变量）
    swap_values(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Original values:\n";
        file << "a = " << static_cast<decltype(a)>(a) << "\n"; // This will show swapped values
        file << "b = " << static_cast<decltype(b)>(b) << "\n";
        file.close();
        std::cout << "Values saved to: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << std::endl;
    }
}

// 更好的版本：保存原始值和交换后的值
template<typename T>
std::string save_swap_process(T a, T b) {
    std::string filename = generate_random_filename(".txt");
    
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    
    // 保存原始值
    T original_a = a;
    T original_b = b;
    
    // 交换值
    swap_values(a, b);
    
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Operation Result\n";
        file << "=====================\n";
        file << "Original values:\n";
        file << "  a = " << original_a << "\n";
        file << "  b = " << original_b << "\n";
        file << "After swap:\n";
        file << "  a = " << a << "\n";
        file << "  b = " << b << "\n";
        file.close();
        std::cout << "Results saved to: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << std::endl;
    }
    
    return filename;
}

int main() {
    // 示例1：交换整数
    int x = 10, y = 20;
    std::cout << "=== Integer Swap Example ===" << std::endl;
    save_swap_process(x, y);
    
    std::cout << std::endl;
    
    // 示例2：交换浮点数
    double p = 3.14, q = 2.71;
    std::cout << "=== Double Swap Example ===" << std::endl;
    save_swap_process(p, q);
    
    std::cout << std::endl;
    
    // 示例3：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "=== String Swap Example ===" << std::endl;
    save_swap_process(str1, str2);
    
    return 0;
}