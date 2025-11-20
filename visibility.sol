// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Base{
    //Cant call private functions after deploying contract
    function privateFunc() private pure returns(string memory){
        return "PrivateFunc is called";
    }
    function testPrivateFunc() public pure returns(string memory){
        return privateFunc();
    }
    function internalFunc() internal pure returns(string memory){
        return "InternalFunc is called";
    }
    function testInternalFunc() virtual public pure returns(string memory){
        return internalFunc();
    }
    function externalFunc() external pure returns(string memory){
        return "ExternalFunc is called";
    }
    /*
    //External functions are only called by other contracts
    function testExternalFunc() public pure returns(string memory){
        //return externalFunc(); //throws error since external functions cant be called inside a contract where it is defined
    }*/ 
}

contract Child is Base{
    //Child contract cant access privateFunc (using private keyword), which is only accessible to the contract it is defined (Contract Base)
    /*function testPrivateFunc() public pure returns(string memory){
        return privateFunc();
    }*/

    //Child can call internal functions which are both accessible to the contract it is defined(Base) and the child contract(Child)
    function testInternalFunc() override public pure returns(string memory){
        return internalFunc();
    }
}

//Other contract
contract Base2{
    //External functions are called by other contracts(Base2)
    function externalFunc() external pure returns(string memory){
        return "ExternalFunc is called";
    }
    //Other contracts cant access internal functions, since it is only called by the contracct it is defined(Base) and the child contract(Child)
    /*function testinternalFunc() internal pure returns(string memory){
        return internalFunc(); // throws error
    }*/

}
