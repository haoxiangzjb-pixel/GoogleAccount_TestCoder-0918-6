const assert = require('assert');
const add = require('./add');

describe('Add Function', function() {
  it('should add two positive numbers correctly', function() {
    const result = add(2, 3);
    assert.strictEqual(result, 5);
  });

  it('should add two negative numbers correctly', function() {
    const result = add(-2, -3);
    assert.strictEqual(result, -5);
  });

  it('should add a positive and a negative number correctly', function() {
    const result = add(5, -3);
    assert.strictEqual(result, 2);
  });

  it('should add zero to a number correctly', function() {
    const result = add(42, 0);
    assert.strictEqual(result, 42);
  });
});