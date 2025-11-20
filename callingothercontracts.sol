/ SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//Callling other functions(without call() method)
/*
Examples
Calling non payable function in another contract
Calling payable function in another contract
*/

contract Callee{
    uint256 public x;
    uint256 public value;
    
    function setX(uint256 _x) public returns(uint256){
        x = _x;
        return x;
    }

    function setXAndEther(uint256 _x) public payable returns(uint256, uint256){
        x = _x;
        value = msg.value;

        return (x, value);
    }
}
//Dont trust addresses of contracts you dont control or own
//Address of Foo contract will inclued in Caller contract which will excuted code from Foo contract insteead of Callee
contract Foo{
    uint256 public x;

    function setX(uint256 _x) public returns(uint256){
        x = _x+1;
        return 0;
    }
}
contract Caller{
    event Updated(uint256 x, uint256 value);

    //Passes first input as Callee contract
    function setX(Callee _callee, uint256 _x) public{
        _callee.setX(_x);
    }
    //Passes first input as Callee contract address
    function setXFromAddress(address _callee, uint256 _x) public{
        //Instantiate Callee contract at address _callee
        Callee callee = Callee(_callee);
        callee.setX(_x);
    }
    
    function setXAndSendEther(Callee _callee, uint256 _x) public payable{
        //Calls setXAndEther() from Callee contract by sending 1ether to Callee.
        //Function call updates x and value state variables in Callee contract
        (uint256 x, uint256 value) = _callee.setXAndEther{value: msg.value}(_x);
        emit Updated(x, value);
    }
}