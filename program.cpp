#include <iostream>
#include <vector>
#include <algorithm>

int main() {
    // Пример массива
    std::vector<int> arr = {3, 5, 7, 2, 8, 6, 4};

    // Найти максимальное число в массиве
    int max_element = *std::max_element(arr.begin(), arr.end());

    std::cout << "Максимальное число в массиве: " << max_element << std::endl;

    return 0;
}