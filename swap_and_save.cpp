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
    std::uniform_int_distribution<> dis(0, 999999);
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swapped_values(T& a, T& b, const std::string& variable_name_a = "a", const std::string& variable_name_b = "b") {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 将结果保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Values after swap:\n";
        file << variable_name_a << " = " << a << "\n";
        file << variable_name_b << " = " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 非修改版本：交换值并保存但不修改原始变量
template<typename T>
void save_swapped_values_no_modify(T a, T b, const std::string& variable_name_a = "a", const std::string& variable_name_b = "b") {
    // 交换副本的值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 将结果保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Values after swap (no original modification):\n";
        file << variable_name_a << " = " << a << "\n";
        file << variable_name_b << " = " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例：整数交换
    int x = 10, y = 20;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    save_swapped_values(x, y, "x", "y");
    std::cout << "After function call: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例：浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    save_swapped_values_no_modify(a, b, "a", "b");
    std::cout << "After function call (original unchanged): a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例：字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Original values: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_swapped_values(str1, str2, "str1", "str2");
    std::cout << "After function call: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}