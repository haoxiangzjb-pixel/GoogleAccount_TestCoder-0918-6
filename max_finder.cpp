#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}

// Функция для генерации случайного имени файла
std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string fileName = "max_program_";
    for (int i = 0; i < 8; ++i) {
        fileName += charset[dis(gen)];
    }
    fileName += ".cpp";
    
    return fileName;
}

int main() {
    // Пример массива
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6};
    
    try {
        int maxNumber = findMax(numbers);
        std::cout << "Максимальное число в массиве: " << maxNumber << std::endl;
        
        // Генерируем случайное имя файла
        std::string randomFileName = generateRandomFileName();
        
        // Создаем содержимое программы
        std::string programContent = R"(
#include <iostream>
#include <vector>
#include <algorithm>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}

int main() {
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6}; // Пример массива
    
    try {
        int maxNumber = findMax(numbers);
        std::cout << "Максимальное число в массиве: " << maxNumber << std::endl;
    } catch (const std::exception& e) {
        std::cerr << "Ошибка: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}
)";
        
        // Сохраняем программу в файл со случайным именем
        std::ofstream file(randomFileName);
        if (!file.is_open()) {
            std::cerr << "Не удалось создать файл: " << randomFileName << std::endl;
            return 1;
        }
        
        file << programContent;
        file.close();
        
        std::cout << "Программа сохранена в файл: " << randomFileName << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Ошибка: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}