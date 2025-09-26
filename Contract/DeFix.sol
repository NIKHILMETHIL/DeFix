// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title DeFix - A Simple Smart Contract Example
/// @notice This contract allows users to deposit and withdraw funds securely.
contract Project {
    address public owner;
    mapping(address => uint256) private balances;

    /// @dev Constructor sets the contract deployer as the owner
    constructor() {
        owner = msg.sender;
    }

    /// @notice Deposit ETH into the contract
    function deposit() external payable {
        require(msg.value > 0, "Deposit must be greater than zero");
        balances[msg.sender] += msg.value;
    }

    /// @notice Withdraw ETH from the contract
    /// @param amount The amount to withdraw
    function withdraw(uint256 amount) external {
        require(amount > 0, "Amount must be greater than zero");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    }

    /// @notice Check balance of the sender
    /// @return The ETH balance of the caller
    function getBalance() external view returns (uint256) {
        return balances[msg.sender];
    }
}

