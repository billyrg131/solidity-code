// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//function selector - first 4 bytes of hash of function signature
contract Receiver{
	event Log(bytes data);
	function transfer(address _to, uint256 amount) external{
		//msg.data returns function selector and its parameters in bytes
		emit Log(msg.data);
	}
}

contract FunctionSelector{
	function getSelector(string calldata _func) external pure returns(bytes4){
		return bytes4(keccak256(bytes(_func)));  
	}
}