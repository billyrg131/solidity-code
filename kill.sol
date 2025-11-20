// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//selfdestruct - used to delete cintracts and forcefully send ether to another contract
contract Kill{
	function kill() external{
		constructor() payable{}
		//Using selfdestruct deletes this contract
		selfdestruct(payable(msg.sender));
	}
	//testCall() fn fails to execute once this contract is deleted
	function testCall() external pure returns(uint256){
		return 123;
	}
}


contract Helper{
	function getEthBalance() external view returns(uint256){
		return address(this).balance;
	}

	function kill(Kill _kill) external{
		//Using address of Kill, selfdestruct forcefully send ether to this contract
		_kill.kill();
	}
}