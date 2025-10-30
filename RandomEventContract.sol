// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义多个事件
    event ValueChanged(address indexed author, uint256 oldValue, uint256 newValue);
    event NewUserRegistered(address indexed user, string name, uint256 registrationTime);
    event FundsWithdrawn(address indexed user, uint256 amount, uint256 remainingBalance);
    
    uint256 public currentValue;
    mapping(address => uint256) public userBalances;
    mapping(address => string) public userNames;
    
    constructor() {
        currentValue = 0;
    }
    
    // 更新值并触发ValueChanged事件
    function updateValue(uint256 _newValue) public {
        uint256 previousValue = currentValue;
        currentValue = _newValue;
        
        emit ValueChanged(msg.sender, previousValue, _newValue);
    }
    
    // 注册新用户并触发NewUserRegistered事件
    function registerUser(string memory _name) public {
        userNames[msg.sender] = _name;
        userBalances[msg.sender] = 100; // 给新用户初始余额
        
        emit NewUserRegistered(msg.sender, _name, block.timestamp);
    }
    
    // 提现并触发FundsWithdrawn事件
    function withdraw(uint256 _amount) public {
        require(userBalances[msg.sender] >= _amount, "Insufficient balance");
        
        userBalances[msg.sender] -= _amount;
        
        emit FundsWithdrawn(msg.sender, _amount, userBalances[msg.sender]);
    }
    
    // 获取当前值
    function getValue() public view returns (uint256) {
        return currentValue;
    }
}