// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
//Importing contracts from local files
import "./foo.sol";
contract TestImport{
    Foo foo = new Foo();

    function getFooName() public view returns(string memory){
        return foo.name();
    }
}

//Importing contracts from Github files
import "github.com/OpenZeppelin/openzeppelin-contracts/blob/audit/M-01/contracts/token/ERC20/ERC20.sol";

contract MyContract is ERC20{}

