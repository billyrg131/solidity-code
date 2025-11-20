// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Receiver{
    event Received(address caller, uint amount, string message);

    fallback() external payable { 
        emit Received(msg.sender, msg.value, "Fallback was called");
    }
    function foo(string memory _message, uint _i) public payable returns(uint){
        emit Received(msg.sender, msg.value, _message);
        return _i + 1;
    }
}

contract Sender{
    event Response(bool success, bytes data);
    //Using call method on existing functions
    function TestCallFoo(address payable _addr) public payable {
         //Call method will show two outputs(boolean variable(set to true/false) and return values from the existing function call in 124 bytes(if existing function is called)
        (bool success, bytes memory data) = _addr.call{value:msg.value, gas:5000}(
            abi.encodeWithSignature("foo(string,uint256)","call foo", 123)
        );
        emit Response(success, data);
    }

    //Using call method on non-existing functions(triggers fallback function)
    function testDoesNotExist(address _addr) public{
        //Call method will show two outputs(boolean variable(set to true/false) and return values from the fallback function call in 0 bytes(since there is no existing function, this will trigger a fallback function that has no outputs)
        (bool success, bytes memory data) = _addr.call(
            abi.encodeWithSignature("doesNotExist()")
        );
        emit Response(success, data);
    }
}

