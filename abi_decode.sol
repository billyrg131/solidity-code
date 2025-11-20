//SPDX-Identifier:MIT
pragma solidity ^0.8.30;

contract ABIDecode{

	struct MyStruct{
		string name;
		uint[2] nums;
	}
	function encode(
		uint256 x, 
		address addr,
		uint256[] calldata arr,
		MyStruct calldata myStruct

	) external pure returns(bytes){
		//Encodes data types into bytes
		return abi.encode(x, addr, arr, myStruct);
	}

	function decode(bytes calldata data) 
		external pure 
		returns(
			uint256 x, 
			address addr, 
			uint[] memory arr,
			MyStruct memory myStruct
		)
	{
		//Abi decodes data into a list of data types
		(x, addr, arr, myStruct) = abi.decode(data, (uint256, address, uint256[], MyStruct));
	}
}