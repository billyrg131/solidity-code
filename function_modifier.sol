// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract FuncModifier{
    address public owner;

    constructor() public payable {
       owner = msg.sender;
    }
    //Restricts write access
    modifier onlyOwner(){
        require(msg.sender == owner, "Not owner");
        _;
    }
    //Function modifier are used to validate inputs
    modifier validAddress(address _addr){
        require(_addr != address(0), "Not valid address");
        _;
    }
    //Modifier are appended to the function signature
    function changeOwner(address _newOwner) public onlyOwner validAddress(_newOwner){
        owner = _newOwner;
    }

    //Reentrancy hack - prevent recursive function calls during execution
    uint public x = 10;
    bool locked;
    modifier noReentrancy() {
        require(!locked, "Locked");
        locked = true;
        _;
        locked = false;

    }


    function decrement(uint _num) public noReentrancy{
        x-=_num;
        if(_num > 1){
            decrement(_num - 1);
        }
    }


}
