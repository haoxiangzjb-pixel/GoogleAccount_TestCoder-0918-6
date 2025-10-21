// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义一个Transfer事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    
    // 定义一个Approval事件
    event Approval(address indexed owner, address indexed spender, uint256 value);

    mapping(address => uint256) private balances;
    mapping(address => mapping(address => uint256)) private allowances;

    constructor() {
        balances[msg.sender] = 1000;
        // 在构造函数中触发一个事件
        emit Transfer(address(0), msg.sender, 1000);
    }

    // 一个函数来执行转账并触发事件
    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
    }

    // 一个函数来批准支出并触发事件
    function approve(address spender, uint256 amount) public {
        allowances[msg.sender][spender] = amount;
        
        // 触发Approval事件
        emit Approval(msg.sender, spender, amount);
    }

    // 获取余额
    function balanceOf(address account) public view returns (uint256) {
        return balances[account];
    }
}