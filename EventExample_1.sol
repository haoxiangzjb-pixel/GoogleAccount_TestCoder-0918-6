// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录转账信息
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    // 定义一个事件，用于记录账户余额更新
    event BalanceUpdated(
        address indexed account,
        uint256 newBalance
    );
    
    // 合约所有者的地址
    address public owner;
    
    // 构造函数
    constructor() {
        owner = msg.sender;
    }
    
    // 定义一个映射来存储账户余额
    mapping(address => uint256) public balances;
    
    // 函数：向指定地址转账并触发事件
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        // 执行转账
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }
    
    // 函数：存入资金并更新余额事件
    function deposit() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        
        balances[msg.sender] += msg.value;
        
        // 触发BalanceUpdated事件
        emit BalanceUpdated(msg.sender, balances[msg.sender]);
    }
    
    // 函数：获取账户余额
    function getBalance(address _account) public view returns (uint256) {
        return balances[_account];
    }
    
    // 内部函数：更新特定账户的余额并触发事件
    function _updateBalance(address _account, uint256 _newBalance) internal {
        balances[_account] = _newBalance;
        emit BalanceUpdated(_account, _newBalance);
    }
}