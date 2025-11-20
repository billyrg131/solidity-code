// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Ownable{
	address public owner;

	constructor(){
		owner = msg.sender;
	}

	modifier onlyOwner(){
		require(msg.sender == owner, "Not owner");
	}

	function setOwner(address _newOwner) onlyOwner{
		require(_newOwner !== address(0), "Invalid address");
	}

	//Only the owner of this contract can call this function
	function onlyOwnerCanCallThisFunc() external onlyOwner{

	}
	
	//Any contract can call this function
	function anyOneCanCall() external onlyOwner{
	
	}
}