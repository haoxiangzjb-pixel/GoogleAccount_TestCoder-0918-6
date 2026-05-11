const assert = require('assert');

// Sample function to test
function add(a, b) {
  return a + b;
}

describe('add function', function() {
  it('should return the sum of two numbers', function() {
    assert.strictEqual(add(2, 3), 5);
  });

  it('should handle negative numbers', function() {
    assert.strictEqual(add(-1, -1), -2);
  });

  it('should handle zero', function() {
    assert.strictEqual(add(0, 5), 5);
  });
});
