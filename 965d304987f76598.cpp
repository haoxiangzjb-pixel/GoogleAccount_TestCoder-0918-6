#include <iostream>
#include <algorithm>
#include <vector>

void printArray(const std::vector<int>& arr) {
    for (int num : arr) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
}

int main() {
    // Example array
    std::vector<int> arr = {64, 34, 25, 12, 22, 11, 90};
    
    std::cout << "Original array: ";
    printArray(arr);
    
    // Sort the array in ascending order
    std::sort(arr.begin(), arr.end());
    
    std::cout << "Sorted array in ascending order: ";
    printArray(arr);
    
    // Allow user to input their own array
    int n;
    std::cout << "Enter the number of elements: ";
    std::cin >> n;
    
    std::vector<int> userArr(n);
    std::cout << "Enter " << n << " integers: ";
    for (int i = 0; i < n; i++) {
        std::cin >> userArr[i];
    }
    
    std::cout << "Original array: ";
    printArray(userArr);
    
    // Sort the user's array in ascending order
    std::sort(userArr.begin(), userArr.end());
    
    std::cout << "Sorted array in ascending order: ";
    printArray(userArr);
    
    return 0;
}