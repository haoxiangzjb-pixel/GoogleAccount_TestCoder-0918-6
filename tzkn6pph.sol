// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义事件
    event DataUpdated(address indexed user, string data, uint256 timestamp);
    event FundsDeposited(address indexed depositor, uint256 amount, uint256 balance);
    event LogAction(string action, address indexed actor, uint256 value);

    mapping(address => uint256) public balances;
    string public storedData;

    // 存款函数，触发FundsDeposited事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        balances[msg.sender] += msg.value;
        
        // 触发存款事件
        emit FundsDeposited(msg.sender, msg.value, balances[msg.sender]);
    }

    // 更新数据函数，触发DataUpdated事件
    function updateData(string memory _data) public {
        storedData = _data;
        
        // 触发数据更新事件
        emit DataUpdated(msg.sender, _data, block.timestamp);
    }

    // 执行操作函数，触发LogAction事件
    function performAction(uint256 _value) public {
        // 执行一些操作
        balances[msg.sender] = balances[msg.sender] + _value;
        
        // 触发日志事件
        emit LogAction("performAction", msg.sender, _value);
    }

    // 提款函数
    function withdraw(uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        payable(msg.sender).transfer(_amount);
        
        // 触发日志事件
        emit LogAction("withdraw", msg.sender, _amount);
    }

    // 获取余额函数
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}