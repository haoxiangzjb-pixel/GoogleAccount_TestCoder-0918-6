// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name, uint256 timestamp);
    event Transfer(address indexed from, address indexed to, uint256 value);

    uint256 private value;
    mapping(address => uint256) private balances;

    constructor() {
        value = 0;
    }

    // 触发ValueChanged事件的函数
    function setValue(uint256 _newValue) public {
        uint256 previousValue = value;
        value = _newValue;
        
        // 触发事件
        emit ValueChanged(msg.sender, previousValue, _newValue);
    }

    // 触发UserRegistered事件的函数
    function registerUser(string memory _name) public {
        // 触发事件
        emit UserRegistered(msg.sender, _name, block.timestamp);
    }

    // 触发Transfer事件的函数
    function sendFunds(address _to, uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _amount);
    }

    // 为用户增加余额的辅助函数
    function addBalance(uint256 _amount) public {
        balances[msg.sender] += _amount;
    }

    // 获取当前值的函数
    function getValue() public view returns (uint256) {
        return value;
    }

    // 获取用户余额的函数
    function getBalance(address _user) public view returns (uint256) {
        return balances[_user];
    }
}