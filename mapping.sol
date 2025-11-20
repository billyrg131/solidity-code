// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Mapping{
    //Mapping returns key-value pairs [address(key), uint(value)]
    //Mapping doesnt allow iteration and displaying its length
    mapping(address => uint) public myMap;
    //Using arrays with mappings, we can able to do iteration and show size of mapping
    uint[] public numbers;

    function get(address _addr) public view returns (uint){
        return myMap[_addr];
    }
    function set(address _addr, uint _i) public{
        myMap[_addr] = _i;
    }
    function push(address _addr) public{
        //array adds the value retrieved from mapping as an element
        numbers.push(get(_addr));
    }
    function returnArray() public view returns (uint[] memory){
        //Returns retrieved mapping values in an array
        return numbers;
    }
    function getArrayLength() public view returns (uint){
        //With all retrieved values of the mapping as elements, you can access the length of mapping
        return numbers.length;
    }
    function remove(address _addr) public{
        delete myMap[_addr];
    }
}
