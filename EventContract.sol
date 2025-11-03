// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message, uint timestamp);

    uint public value;

    constructor(uint initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    function updateValue(uint newValue) public {
        uint oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    function sendFunds(address payable recipient, uint amount) public payable {
        require(msg.value >= amount, "Insufficient funds");
        recipient.transfer(amount);
        emit Transfer(msg.sender, recipient, amount);
    }

    function logMessage(string memory message) public {
        emit LogMessage(message, block.timestamp);
    }
}