// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录账户余额变化
    event BalanceChanged(
        address indexed account,
        uint256 oldBalance,
        uint256 newBalance,
        string action
    );
    
    // 另一个事件，用于记录转账
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    // 合约状态变量
    mapping(address => uint256) private balances;
    
    // 合约构造函数
    constructor() {
        balances[msg.sender] = 1000;
        emit BalanceChanged(msg.sender, 0, 1000, "Initial deposit");
    }
    
    // 获取账户余额
    function getBalance(address account) public view returns (uint256) {
        return balances[account];
    }
    
    // 存款函数
    function deposit() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        
        uint256 oldBalance = balances[msg.sender];
        balances[msg.sender] += msg.value;
        
        // 触发余额变化事件
        emit BalanceChanged(
            msg.sender, 
            oldBalance, 
            balances[msg.sender], 
            "Deposit"
        );
    }
    
    // 提款函数
    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        uint256 oldBalance = balances[msg.sender];
        balances[msg.sender] -= amount;
        
        // 触发余额变化事件
        emit BalanceChanged(
            msg.sender, 
            oldBalance, 
            balances[msg.sender], 
            "Withdrawal"
        );
    }
    
    // 转账函数
    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        require(to != address(0), "Invalid recipient address");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // 触发转账事件
        emit Transfer(msg.sender, to, amount);
        
        // 触发发送方余额变化事件
        emit BalanceChanged(
            msg.sender,
            balances[msg.sender] + amount,
            balances[msg.sender],
            "Transfer out"
        );
        
        // 触发接收方余额变化事件
        uint256 oldBalanceTo = balances[to] - amount;
        emit BalanceChanged(
            to,
            oldBalanceTo,
            balances[to],
            "Transfer in"
        );
    }
}