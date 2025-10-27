#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".cpp") {
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    std::uniform_int_distribution<int> distribution(100000, 999999);
    
    int random_num = distribution(generator);
    return "swap_code_" + std::to_string(random_num) + extension;
}

int main() {
    // 示例：交换不同类型的变量
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swap_values(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    double a = 3.14, b = 2.71;
    std::cout << "交换前: a = " << a << ", b = " << b << std::endl;
    swap_values(a, b);
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl;

    std::string str1 = "Hello", str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swap_values(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;

    // 将交换函数的代码保存到随机命名的文件中
    std::string filename = generate_random_filename(".txt");
    std::ofstream file(filename);
    
    if (file.is_open()) {
        file << "// 模板函数：交换两个变量的值\n";
        file << "template<typename T>\n";
        file << "void swap_values(T& a, T& b) {\n";
        file << "    T temp = a;\n";
        file << "    a = b;\n";
        file << "    b = temp;\n";
        file << "}\n";
        file.close();
        std::cout << "\n交换函数代码已保存到文件: " << filename << std::endl;
    } else {
        std::cout << "\n无法创建文件!" << std::endl;
    }

    return 0;
}