const assert = require('assert');

// Sample function to test
function multiply(a, b) {
  return a * b;
}

describe('multiply function', function() {
  it('should return the product of two positive numbers', function() {
    assert.strictEqual(multiply(3, 4), 12);
  });

  it('should return zero when one argument is zero', function() {
    assert.strictEqual(multiply(5, 0), 0);
  });

  it('should return positive result when both arguments are negative', function() {
    assert.strictEqual(multiply(-2, -3), 6);
  });

  it('should return negative result when one argument is negative', function() {
    assert.strictEqual(multiply(-2, 3), -6);
  });
});
