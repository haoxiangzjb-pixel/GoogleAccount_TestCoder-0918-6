// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // Define events
    event NewUserRegistered(address indexed user, string name, uint registrationTime);
    event FundsDeposited(address indexed depositor, uint amount, uint totalBalance);
    event Withdrawal(address indexed withdrawer, uint amount, uint remainingBalance);

    mapping(address => uint) public balances;
    mapping(address => bool) public registeredUsers;
    string[] public userNames;

    function registerUser(string memory name) public {
        require(!registeredUsers[msg.sender], "User already registered");
        registeredUsers[msg.sender] = true;
        userNames.push(name);
        emit NewUserRegistered(msg.sender, name, block.timestamp);
    }

    function deposit() public payable {
        require(registeredUsers[msg.sender], "User must be registered first");
        balances[msg.sender] += msg.value;
        emit FundsDeposited(msg.sender, msg.value, balances[msg.sender]);
    }

    function withdraw(uint amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
        emit Withdrawal(msg.sender, amount, balances[msg.sender]);
    }

    function getBalance() public view returns (uint) {
        return balances[msg.sender];
    }
}