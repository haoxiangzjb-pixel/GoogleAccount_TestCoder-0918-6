const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回只包含偶数的新数组
 */
function filterEvenNumbers(arr) {
  if (!Array.isArray(arr)) {
    throw new Error('Input must be an array');
  }
  
  return arr.filter(num => {
    if (typeof num !== 'number' || !Number.isInteger(num)) {
      throw new Error('Array must contain only integers');
    }
    return num % 2 === 0;
  });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名，默认为 '.txt'
 * @returns {string} - 随机生成的文件名
 */
function generateRandomFileName(extension = '.txt') {
  const randomString = Math.random().toString(36).substring(2, 10);
  const timestamp = Date.now();
  return `${randomString}_${timestamp}${extension}`;
}

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 返回保存文件的路径
 */
function filterEvenNumbersAndSave(arr, outputDir = './') {
  // 过滤偶数
  const evenNumbers = filterEvenNumbers(arr);
  
  // 生成随机文件名
  const fileName = generateRandomFileName('.json');
  const filePath = path.join(outputDir, fileName);
  
  // 将偶数数组保存到文件
  fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
  
  console.log(`偶数数组已保存到文件: ${filePath}`);
  console.log('偶数数组内容:', evenNumbers);
  
  return filePath;
}

// 示例使用
if (require.main === module) {
  const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
  console.log('原始数组:', testArray);
  
  try {
    const savedFilePath = filterEvenNumbersAndSave(testArray, '/workspace');
    console.log('文件保存成功:', savedFilePath);
  } catch (error) {
    console.error('错误:', error.message);
  }
}

module.exports = {
  filterEvenNumbers,
  filterEvenNumbersAndSave,
  generateRandomFileName
};