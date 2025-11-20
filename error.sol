// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Account {
    uint public balance;
    uint public constant MAX_UINT = 2 ** 256 - 1;

    function deposit(uint _amount) public{
        //if balance + _amount doesn't overflow if balance + _amount >= balance
        uint oldBalance = balance;
        uint newBalance = balance + _amount;
        //Failed require statements doesnt use all of the gas
        require(newBalance>=oldBalance, "Overflow");
        balance = newBalance;
        //Assert always evaluate condition to true
        //If false, there is a bug in the code
        //Failed assertions consume all of the gas
        assert(balance>=oldBalance);
    }
    function withdraw(uint _amount) public{
        uint oldBalance = balance;

        //balance - _amount doesnt underflow if balance >= _amount
        require(balance>=_amount, "Underflow");

        //Revert is called if invalid if statement evaluates to true
        //Revert is used to check complex conditions
        /*if(balance < _amount){
            revert("Underflow");
        }*/
        balance -= _amount;
        assert(balance<=oldBalance);
    }
}
