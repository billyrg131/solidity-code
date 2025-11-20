// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Array{
    //Dynamic sized array
    uint[] public myArray;
    //Fixed sized array
    uint[10] public myFixedSizeArray;

    function push(uint _i) public{
        myArray.push(_i);
    }
    function pop() public {
        myArray.pop();
    }
    function getLength() public view returns(uint){
        return myArray.length;
    }
    function remove(uint _index)public{
        delete myArray[_index];
    }
    function showArray() public view returns(uint[] memory){
        return myArray;
    }
}

//For compact arrays, removing elements decreases the array length
contract CompactArray{
    uint[] public nums;
    function removeItem(uint _index) public{
        //Assign the index of removed element to the index of the last element
        nums[_index] = nums[nums.length - 1];
        //Then removed the last element, decreasing the array length
        nums.pop();
    }
    function test() public{
        nums.push(1);
        nums.push(2);
        nums.push(3);
        nums.push(4);
        // [1,2,3,4]
        removeItem(1);
        
        // [1,4,3]
        //Check if array length has decreased
        assert(nums.length == 3);
        assert(nums[0] == 1);
        assert(nums[1] == 4);
        assert(nums[2] == 3);

        removeItem(2);
        //[1,4]
        assert(nums.length == 2);
        assert(nums[0] == 1);
        assert(nums[1] == 4);
        
    }
    function listArray()public view returns(uint[] memory){
        return nums;
    }

}
