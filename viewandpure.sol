// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract ViewAndPure{
    uint public x = 1;

    //View functions
    //View function doesnt modify state
    /*function addToX(uint y) public view returns(uint){
        return x+y;
    }
    //Modifying value of state variable from a view function throws an error
    /*function updateX() public view returns(uint){
        return x += 1;
    }
    //Cant call functions that are non-view or non-pure as a view function
    function foo() public returns (uint){
        return 1;
    }
    function invalidViewFunc() public view returns (uint){
        return (foo());
    }*/

    //Pure functions
    //Pure functions cant modify state and cant read state
    function addToX(uint y) public pure returns(uint){
        return x+y;
    }
    function add(uint i, uint j) public pure returns(uint){
        return i+j;
    }
    //Pure functions cant call non-pure functions
    function fooPure() public{
      
    }
    function invalidPureFunc() public pure {
        fooPure();
    }

}
