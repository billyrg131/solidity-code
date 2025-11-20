// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Account{
	address public bank;
	address public owner;


	constructor(address _owner) payable{
		bank = msg.sender;
		owner = _owner;
	}
}

contract AccountFactory{
	Account[] public accounts;

	function createOwner(address _owner) external{
		Account account = new Account{value:111}(_owner);
		accounts.push(account);
	}
}