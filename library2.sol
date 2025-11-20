// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/*
Library - no storage, no ether

Embedded(code from library is embedded in the contract when it's compiled) - library has internal functions
Deployed or linked - library has public or external functions

Examples
-Safemath - prevents uint overflow
-Deleting element from array without gaps
*/

library SafeMath{
    function add(uint256 x, uint256 y) internal pure returns(uint256){
        uint256 z = x+y;
        require(z>=x, "Overflow");
        return z;
    }
}

contract TestSafeMath{
    //using library SafeMath for type B - attach functions from Library SafeMath to type uint256
    using SafeMath for uint256;

    uint256 public MAX_UINT = 2 ** 256 - 1;
    function testAdd(uint256 x, uint256 y) public pure returns(uint256){
        //Solidity implicity adds uint x as the first parameter of add() fn from SafeMath Library
        return x.add(y);
    }
}

//Library used to remove an element from an array without any gaps
library Array{
    function remove(uint[] storage arr, uint256 index) public{
        arr[index] = arr[arr.length-1];
        arr.pop();
    }
}

contract TestArray{
    //This contract attaches functions from library Array to type uint256[]
    using Array for uint256[];
    uint256[] public arr;
    function testArrRemove() public{
        for(uint256 i=0; i < 5; i++){
            //Push element i after every increment to arr
            arr.push(i);
            //[0,1,2,3,4]
        }
        //Using remove() fn from Array library, it removes at value of removed index.
        //And replaces it with value of the last element. 
        //Also the last element is deleted from the array, decreasing the array size.
        arr.remove(2);
        //[0,1,4,3]

        assert(arr.length == 4);
        assert(arr[0] == 0);
        assert(arr[2] == 4);

    }
}