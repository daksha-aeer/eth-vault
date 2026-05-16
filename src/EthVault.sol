// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// a public vault that allows users to deposit and withdraw eth
contract EthVault {
    mapping(address => uint256) public addressToAmount;

    function deposit() public payable {
        uint256 amount = msg.value;
        addressToAmount[msg.sender] = addressToAmount[msg.sender] + amount;
    }

    function withdraw(uint256 amount) public {
        uint256 existingBalance = addressToAmount[msg.sender];
        require(amount <= existingBalance);

        addressToAmount[msg.sender] -= amount;

        (bool sent, ) = msg.sender.call{value: amount}("");
        require(sent, "Failed to send Ether");
    }

    receive() external payable {
        deposit();
    }

    fallback() external payable {
        deposit();
    }
}
