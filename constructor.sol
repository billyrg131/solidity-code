// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Constructor{
    uint public x;
    uint public y;

    address public owner;
    uint public createdAt;
    constructor(uint _x, uint _y){
        x=_x;
        y=_y;
        owner=msg.sender;
        createdAt=block.timestamp;
    }
}
