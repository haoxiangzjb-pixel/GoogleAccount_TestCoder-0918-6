// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('Array must contain only numbers');
        }
        return num % 2 === 0;
    });
}

// Function to save array to a randomly named file
function saveArrayToFile(arr, prefix = 'output') {
    const fs = require('fs');
    const path = require('path');
    
    // Generate a random filename
    const randomSuffix = Math.random().toString(36).substring(2, 10);
    const fileName = `${prefix}_${randomSuffix}.json`;
    const filePath = path.join(__dirname, fileName);
    
    // Write the array to the file
    fs.writeFileSync(filePath, JSON.stringify(arr, null, 2));
    
    console.log(`Array saved to: ${filePath}`);
    return filePath;
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const evenNumbers = filterEvenNumbers(numbers);
console.log('Original array:', numbers);
console.log('Even numbers:', evenNumbers);

// Save the filtered array to a random file
saveArrayToFile(evenNumbers, 'even_numbers');

module.exports = { filterEvenNumbers, saveArrayToFile };