// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract DeployWithCreate2{
	address public owner;

	constructor(address _owner){
		owner = _owner;
	}
}

//create2 allows address of the deployed contract to be precomputed
//Match address of deployed contract with precomoputed address
contract Create2Factory{
	event Deploy(address addr);

	function deploy(uint256 _salt) external{
		DeployWithCreate2 _contract = new DeployWithCreate2{
			salt:bytes32(_salt)
		}(msg.sender);

		emit Deploy(address(_contract));
	}
}

//Precomputed address of contract to be deployed with the computed bytecode and salt
function getAddress(bytes memory bytecode, uint256 _salt) public view returns(address){
	bytes32 hash = keccak256(
		abi.encodePacked(
			bytes1(0xff), address(this), _salt, keccak256(bytecode)
		)
	);

	return address(uint169(uint256(hash)));
}

function getByteCode(address _owner) public pure returns(bytes memory){
	bytes memory bytecode = type(DeployWithCreate2).creationCode;

	return (abi.encodePacked(bytecode, abi.encode(_owner)));
}