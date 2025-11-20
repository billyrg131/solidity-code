/ SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
//Ether-units
//Order(descending)
//Ether->Milliether->Microether->Gwei->Mwei->Kwei->Wei

contract EtherUnits{
    uint public oneWei = 1 wei;
    uint public oneEther = 1 ether;

    function testOneWei() public pure returns (bool){
        //Function bool true if I wei is equal to 1
        return 1 wei == 1;
    }
    function testOneEther() public pure returns (bool){
        //Function bool true if I ether is equal to 1e18wei
        return 1 ether == 1e18 wei;
    }
}contract EtherUnits{
    uint public oneWei = 1 wei;
    uint public oneEther = 1 ether;

    function testOneWei() public pure returns (bool){
        return 1 wei == 1;
    }
    function testOneEther() public pure returns (bool){
        return 1 ether == 1e18 wei;
    }
}
