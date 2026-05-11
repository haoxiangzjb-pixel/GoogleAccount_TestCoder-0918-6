const assert = require('assert');

// Function to test: adds two numbers
function add(a, b) {
  return a + b;
}

describe('add function', function() {
  it('should return the sum of two positive numbers', function() {
    assert.strictEqual(add(2, 3), 5);
  });

  it('should return the sum of a negative and a positive number', function() {
    assert.strictEqual(add(-1, 5), 4);
  });

  it('should return zero when adding two zeros', function() {
    assert.strictEqual(add(0, 0), 0);
  });

  it('should handle decimal numbers', function() {
    assert.strictEqual(add(1.5, 2.5), 4);
  });
});
