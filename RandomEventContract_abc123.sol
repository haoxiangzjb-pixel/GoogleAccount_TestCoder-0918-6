// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义一个事件，用于记录数值变化
    event ValueChanged(
        address indexed changer,
        uint256 oldValue,
        uint256 newValue
    );
    
    // 另一个事件，用于记录用户操作
    event UserAction(
        address indexed user,
        string action,
        uint256 timestamp
    );
    
    // 状态变量
    uint256 public currentValue;
    address public owner;
    
    // 构造函数
    constructor() {
        currentValue = 0;
        owner = msg.sender;
        emit ValueChanged(address(0), 0, currentValue);
        emit UserAction(msg.sender, "Contract deployment", block.timestamp);
    }
    
    // 更新数值函数
    function updateValue(uint256 newValue) public {
        uint256 oldValue = currentValue;
        currentValue = newValue;
        
        // 触发数值变化事件
        emit ValueChanged(msg.sender, oldValue, newValue);
        emit UserAction(msg.sender, "Value updated", block.timestamp);
    }
    
    // 增加数值函数
    function increment(uint256 amount) public {
        uint256 oldValue = currentValue;
        currentValue += amount;
        
        // 触发数值变化事件
        emit ValueChanged(msg.sender, oldValue, currentValue);
        emit UserAction(msg.sender, "Value incremented", block.timestamp);
    }
    
    // 减少数值函数
    function decrement(uint256 amount) public {
        require(currentValue >= amount, "Cannot decrement below zero");
        uint256 oldValue = currentValue;
        currentValue -= amount;
        
        // 触发数值变化事件
        emit ValueChanged(msg.sender, oldValue, currentValue);
        emit UserAction(msg.sender, "Value decremented", block.timestamp);
    }
}