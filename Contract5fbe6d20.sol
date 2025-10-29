// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomPayableContract {
    address payable public owner;
    uint256 public totalBalance;

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function that allows the contract to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        totalBalance += msg.value;
    }

    // Another payable function with additional functionality
    function payAndStore() public payable returns (uint256) {
        require(msg.value > 0, "Payment amount must be greater than 0");
        
        totalBalance += msg.value;
        
        // Emit an event to log the transaction
        emit PaymentReceived(msg.sender, msg.value, totalBalance);
        
        return totalBalance;
    }

    // Function to withdraw funds (only owner)
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = address(this).balance;
        totalBalance = 0;
        owner.transfer(amount);
    }

    // Function to get contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Event to log payments
    event PaymentReceived(address indexed payer, uint256 amount, uint256 totalBalance);
}