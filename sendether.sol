// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract SendEther{
    //Function sends ether and forwards 2300 gas, returns error(false)
    function sendViaTransfer(address payable _to) public payable {
        _to.transfer(msg.value);
    }
    //Function sends ether and forwards 2300 gas, returns bool(true/false)
    function sendViaSend(address payable _to) public payable {
        bool sent = _to.send(msg.value);
        require(sent, "Failed to send ether");
    }
    //Function sends ether and forwards 2300 gas/set custom gas, returns bool(true/false)
    function sendViaCall(address payable _to) public payable{
        (bool sent, bytes memory data) = _to.call{value: msg.value, gas:1000}("");
        require(sent, "Failed to send ether");
    }
}

contract ReceiveEther{
    //Inorder to receive ether, the receiving contract must have a payable fallback function
    //And the amount of ether sent must be within the receiving contract ether limit
    fallback() external payable { }

    function getBalance() public view returns(uint) {
        return address(this).balance;
    }
}
