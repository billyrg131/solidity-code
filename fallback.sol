// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Fallback{
    event Log(uint gas);
    //Emitting events uses less gas than the gas forwarded to payable fallback function
    //send/transfer - forwards 2300 gas to the fallback function
    //call - forwards all of the gas
    //Not recommendedd to write code in fallback function which will consumee all of the gas as an error is thrown, since send and transfer only forward 2300 gas to fallback function.
    fallback() external payable {
        //Event Log records amount of gas left after the fallback function was called
        emit Log(gasleft());
    }

    function getBalance() public view returns(uint){
        return address(this).balance;
    }
}

contract sendToFallback{
    //Sending ether and forwards 2300 gas by transfer() to the address of Fallback contract
    function transferToFallback(address payable _to) public payable {
        _to.transfer(msg.value);
    }
    //Using call method to send ether and forward gas(default) or set gas to fallback function which returns boolean to true/false
    function callToFallback(address payable _to) public payable {
        (bool sent,) = _to.call{value:msg.value}("");
        require(sent, "Failed to send ether");
    }
}
