/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('数组中必须只包含数字');
        }
        return num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名
 * @returns {string} - 随机生成的文件名
 */
function generateRandomFileName(extension = '.txt') {
    const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
    return randomString + extension;
}

/**
 * 将过滤后的偶数保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 返回保存的文件名
 */
function filterAndSaveEvenNumbers(arr, outputDir = './') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFileName = generateRandomFileName('.json');
    const filePath = outputDir + randomFileName;
    
    // 将偶数数组转换为JSON字符串并保存到文件
    const fs = require('fs');
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`偶数已过滤并保存到文件: ${filePath}`);
    console.log(`过滤出的偶数:`, evenNumbers);
    
    return filePath;
}

// 示例使用
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原始数组:', numbers);

const evenNumbers = filterEvenNumbers(numbers);
console.log('过滤出的偶数:', evenNumbers);

// 保存到随机命名的文件
const savedFileName = filterAndSaveEvenNumbers(numbers, './');
console.log('保存的文件名:', savedFileName);

// 导出函数以供其他模块使用
module.exports = {
    filterEvenNumbers,
    filterAndSaveEvenNumbers,
    generateRandomFileName
};