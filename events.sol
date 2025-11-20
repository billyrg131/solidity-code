// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//Events 
//Create and emit events
//Event logging - cheapest form of storage when listeening events made by transaction in the blockchain
contract Event{
    event Log(address indexed sender, string message);
    event AnotherLog();

    function fireEvents() public {
        emit Log(msg.sender, "Hello");
        emit Log(msg.sender, "Hi there");
        emit AnotherLog();
    }
}
