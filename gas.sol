// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Gas {
    function testGasRefund() public view returns(uint){
        return tx.gasprice;
    }
    //Function fails, as the amount of gas is completely consumed and changes to the state variable are reverted.
    uint public i = 0;
    function forever() public{
        while(true){
            i+=1;
        }
    }
} 
