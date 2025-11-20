// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Function {
    //Public function input restrictions 
    //Function doesnt allow the following inputs: mapping, multidimensional dynamic array
    /*function mapInput(mapping(uint=>uint) memory _map) public{
    }

    function multiDimFixedSizeArrayInput(uint[9][9] memory _arr) public{
    }
    function multiDimDynamicSizeArrayInput(uint[][] memory _arr) public{

    }
    function arrayInput(uint[] memory _arr) public{

    }*/

    //Putting a bound of array size limits amount of gas used from input
    /*uint MAX_ARR_LENGTH = 10;

    function ArrInput(){
        if(arr.length > MAX_ARR_LENGTH){
            //throw error
        }
    }*/
    //Public function output restrictions
    //Function doesnt allow the following outputs: mapping, multidimensional dynamic array
    /*mapping(uint=>uint) map;
    uint[] arr;
    uint[9][9] arr2DFixed;
    uint[][] arr2D;

    function mapOutput() public returns(mapping(uint=>uint) memory){
        return map;
    }
    function multiDimFixedSizeArrayOutput() public returns(uint[9][9] memory){
        return arr2DFixed;
    }
    function multiDimDynamicSizeArrayOutput() public returns(uint[][] memory){
        return arr2D;
    }
    function arrayOutput() public returns(uint[] memory){
        return arr;
    }*/
    //Return multiple outputs
    function returnMultipleVals() public pure returns(uint, bool, uint){
        return (1, true, 4);
    }

    function f() public pure returns(uint){
        return 1;
    }
    function g() public pure returns(uint){
        return 3;
    }
    function h() public pure returns(uint, uint){
        return(f(), g());
    }
    //Destructuring assingment
    function destructuringAssignments() public pure returns(uint, bool, uint, uint,uint){
        //Assign data types with variable names in order to the return values of the function
        (uint i, bool b, uint j) = returnMultipleVals();
        //Values can be left out(such as the second parameter)
        (uint x, , uint y) = (4, 5, 6);

        return(i, b, j, x, y);
    }
