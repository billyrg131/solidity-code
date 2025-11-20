//SPDX-Identifier: MIT
pragma solidity ^0.8.30;

contract BitwiseOps{
	//uint256 x = 1110 = 8+4+2+0 = 14
	//uint256 y = 1011 = 8+0+2+1 = 11
	//x & y = 1010 = 10

	//bitwise & operatoor returns a 1 if both bits from each inputs are 1, 
	//returns 0, if one of the input has a bit of 0.
	function and(uint256 x, uint256y) external pure returns(uint256){
		return x & y;
	}

	//uint256 x = 1100 = 8+4+0+0 = 12
	//uint256 y = 1001 = 8+0+0+1 = 9
	//x | y = 1101 = 8+4+0+1 = 13

	//bitwise or operator returns a 1 if either inputs have bits of 1
	function or(uint256 x, uint256y) external pure returns(uint256){
		return x | y;
	}

	//uint256 x = 1100 = 8+4+0+0 = 12
	//uint256 y = 0101 = 0+4+0+1 = 5
	//x ^ y = 1001 = 8+0+0+1 = 9

	//xor returns 0 if both bits from each input are 1, returns 1 if both bits from each //inputs are 1 and 0.
	function xor(uint256 x, uint256y) external pure returns(uint256){
		return x ^ y;
	}
	//x = 00001100 = 0+0+0+0+8+4+0+0 = 12
	//˜x = 11110011 = 128+64+32+16+0+0+2+1 = 243

	//nor operator flips bits of 0 and 1 to 1 and 0
	function not(uint8 x) external pure returns(uint8){
		return ~x;
	}

	1 << 0 = 0001 --> 0001 = 1 
	1 << 1 = 0001 --> 0010 = 2
	1 << 2 = 0001 --> 0100 = 4
	1 << 3 = 0001 --> 1000 = 8
	3 << 2 = 0011 --> 1100 = 12
	//shiftLeft shifts bits of 1 to the left side
	function shiftLeft(uint256 x, uint256 bits) external pure returns(uint256){
		return x << bits;
	}

	8 >> 0 = 1000 --> 1000 = 8
	8 >> 1 = 1000 --> 0100 = 4
	8 >> 2 = 1000 --> 0010 = 2
	8 >> 3 = 1000 --> 0001 = 1
	8 >> 4 = 1000 --> 0000 = 0
	12 >> 1 = 1100 --> 0110 = 6  
	//shiftRight shifts bits of 1 to the right side
	function shiftRight(uint256 x, uint256 bits) external pure returns(uint256){
		return x >> bits;
	}

	//Get last n bits from x
	//Example
	//     x = 1101, n=3,
	//output = 0101

	function getLastNBits(uint256 x, uint256 n) external pure returns(uint256){

		//Example, last 3 bits
		//x = 1101 = 13
		//mask = 0111 
		//x & mask = 0101

		//1 << 3 = 1000 - 1 --> 0111
		uint256 mask = (1 << n) - 1;
		retrun x & mask;
	}

	//Get last n of bits using mod operator
	function getLastNBitsUsingMod(uint256 x, uint256 n) external pure returns(uint256){
		return x      % (1 << n);
	}

}