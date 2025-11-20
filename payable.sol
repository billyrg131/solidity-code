// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Wallet{
    event Deposit(address sender, uint amount, uint balance);
    event Withdraw(uint amount, uint balance);
    event Transfer(address to, uint amount, uint balance);


    address payable public owner;

    constructor() public payable {
        owner = payable(msg.sender);
    }
    function deposit() public payable{
        emit Deposit(msg.sender, msg.value, address(this).balance);
    }

    function nonPayable() public{
    }
    modifier onlyOwner(){
        require(msg.sender == owner, "Not owner");
        _;
    }
    function withdraw(uint _amount) public payable onlyOwner{
        owner.transfer(_amount);
        emit Withdraw(_amount, address(this).balance);
    }
    function transfer(address payable _to, uint _amount) public payable onlyOwner{
        _to.transfer(_amount);
        emit Transfer(_to, _amount, address(this).balance);
    }
    function getBalance() public view returns (uint){
        return address(this).balance;
    }
}
//1,000,000,000,000,000,000
//1000000000000000000 - 1e18wei(1 ether)
//Receipient address = 0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2
