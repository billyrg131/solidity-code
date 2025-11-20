// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Loop{
    uint public count;
    function loop(uint _n) public{
        //For loop updates the state variable count by increment count by 1 after every iteration
        for(uint i = 0; i < _n; i++){
            count+=1;
        }
    }
}
