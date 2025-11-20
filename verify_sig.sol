//SPDX-License-Identifier:MIT
pragma solidity ^0.8.30;


/*
Signature verification

#Signing
1. Create message to sign
2. Hash the message
3. Sign the hash(off chain, keep your private key secret)

#Verify
1. Recreate hash from the original message
2, Recover signer from signature and hash
3. Compare recovered signer to claimed signer

*/
contract VerifySignature{
	function getMessageHash(
		address _to, uint256 _amount, string memory _message, uint256 _nonce
	)
		public pure returns(bytes32)
	{
		return keccak256(abi.encodePacked(_to, _amount, _message, _nonce));
	}

	/*
	Signature is produced by signing a keccak256 hash with the following format:
	"\x19Ethereum Signed Message\n"+len(msg)+msg

	keccak256(
		"\x19Ethereum Signed Message\n32", msgHash
	)
	*/

	//Message Hash(getMessageHash()) - 0x79728e59063d3ca39eb8772c22fc1a64b97e58aca046928ca8f83e4227721e43
	//MetaMask Account Address: 0x0234c75c8b12cd9c55767b0f249fdd7dc343a459
	//Signature created from MetaMask: 0x9e61495aa53f8033cf582aa953f30abf6f6122b0bdadf3867d53c9f601f7862826a7a11c18b49f855203a39d1399baefc8ef3ccb399ad812aa601fd3c41a591d1c
    
    function getEthSignedMessageHash(bytes32 _messageHash)
		public pure returns(bytes32)
	{
		return keccak256(
			abi.encodePacked(
                "\x19Ethereum Signed Message:\n32",
			    _messageHash
            )
		);
	}

	function verify(
		address _signer,
		address _to, uint256 _amount, string memory _message, uint256 _nonce,
		bytes memory _signature
	)
		public pure returns(bool)
	{
		bytes32 messageHash = getMessageHash(_to, _amount, _message, _nonce);
		bytes32 ethSignedMessageHash = getEthSignedMessageHash(messageHash);

		return recoveredSigner(ethSignedMessageHash, _signature) == _signer;
	}

	function recoveredSigner(
		bytes32 _ethSignedMessageHash, 
		bytes memory _signature
	)
		public pure returns(address)
	{
		(bytes32 r, bytes32 s, uint8 v) = splitSignature(_signature);

		return ecrecover(_ethSignedMessageHash, v,r,s);
	}


	function splitSignature(
		bytes memory _sig
	)
		public pure returns(bytes32 r, bytes32 s, uint8 v)
	{
		require(_sig.length == 65, "invalid signature length");

		assembly{
			r:=mload(add(_sig, 32))
			s:=mload(add(_sig, 64))
			v:=byte(0, mload(add(_sig, 96)))
		}
	}
}