#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <cstdlib>

int main() {
    // Create a sample array for demonstration
    std::vector<int> arr = {3, 7, 2, 9, 1, 5, 8};
    
    // Find maximum element
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Maximum element in the array: " << max_element << std::endl;
    
    return 0;
}