//SPDX-Identifier: MIT
pragma solidity ^0.8.30;

contract XYZ{
	function someFuncWithManyInputs(
		uint256 x, uint256 y, uint256 z, address a, bool b, string memory c
	) public pure returns(uint256){

	}
	//Many inputs from various data types must be passed in order
	function callFunc() external pure returns(uint256){
		returns someFuncWithManyInputs(1, 2, 3, address(0), true, "c");
	} 
	//Calling with key-value pairs - (doesnt have order of inputs)
	function callFuncWithKeyValue() external pure returns(uint256){
		returns someFuncWithManyInputs(
			{
				x: 1,
				y: 2,
				z: 3,
				a: address(0),
				b: true,
				c: "c"
			}

		);
	} 
}
