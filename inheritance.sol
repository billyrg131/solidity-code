// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/*
//Inherit functions from parent contract - is keyword
//Function overridden must be declared as a virtual function
contract A{
    function getContractName() virtual public pure returns(string memory){
        return "Contract A";
    }
}

//Include override specifier when overriding functions from parent contract
contract B is A{
    function getContractName() override public pure returns(string memory){
        return "Contract B";
    }
}

//Passing parameters to parent constructor

contract C {
    string public name;
    constructor(string memory _name) public {
        name = _name;
    }
}

contract D is C{
    constructor(string memory _name) C(_name) public{

    }
}
*/

//Inheritance(multiple parent contracts)

//Parent Contract A
contract A {
    function foo() virtual public pure returns (string memory) {
        return "A";
    }
}

// Parent Contract B
contract B {
    function foo() virtual public pure returns (string memory) {
        return "B";
    }

    /*function bar() public pure returns (string memory) {
        return "B";
    }*/
}

// Child Contract C
contract C is A, B {
    
    // If you want to override the foo function in contract C, you can do so here
    function foo() virtual public pure override(A, B) returns (string memory) {
        return "C";
    }

}

contract D is A, C {
    
   function foo() public pure override(A, C) returns (string memory) {
        return "D";
    }

}

//Calling functions from parent contracts using events

contract E {
    event Log(string message);

    function foo1() virtual public{
        emit Log("E.Foo was called");
    }
    function bar1() virtual  public{
        emit Log("E.bar was called");
    }
}

contract F is E{
    function foo1() virtual override  public{
        emit Log("F.foo was called");
        E.foo1();
    }
    //Using super keyword to call functions from all parent contracts
    function bar1() virtual override public{
        emit Log("F.bar was called");
        super.bar1();
    }
}

contract G is E{
    function foo1() virtual override  public{
        emit Log("G.foo was called");
        //Calls function of the most base-like contract(top parent)
        E.foo1();
    }
    function bar1() virtual override public{
        emit Log("G.bar was called");
        //Using super keyword to call functions from all parent contracts
        super.bar1();
    }
}
contract H is F, G{
    function foo1() override(F, G) public{
        emit Log("H.foo was called");
        E.foo1();
    }
    function bar1() override(F, G) public{
        emit Log("H.bar was called");
        super.bar1();
    }
}

//Inheritance: Constructors
//Callling parent constructors
//Parent contract
contract X{
    string public name;
    event Log1(string message);
    constructor(string memory _name) public{
        name = _name;
        emit Log1(_name);
    }
}

//Parent contract
contract Y {
    event Log2(string message);
    string public text;
    constructor(string memory _text) public{
        text = _text;
        emit Log2(_text);

    }
}
//Child contract
contract X1 is X("Hi"), Y("Another message"){

}
//Child contract
contract X2 is X, Y{
    //Passing fixed parameters to parent constructor
    constructor() X("Hi") Y("Another message") public{

    }
}
//Child contract
contract X3 is X, Y{
    //Passing variable parameters eg. _name to parent constructor
    constructor(string memory _name, string memory _text) X(_name) Y(_text) public{

    }
}

//Order of parent constructor calls
//Using events which are used to give order of parent constructor calls

contract X4 is X("X was called"), Y("Y was called"){

}

contract X5 is Y("X was called"), X("Y was called"){

}

//Overriding state variables from parent contracts

contract P{
    address public addr = 0x0000000000000000000000000000000000000001;
    function getAddressName() public view returns(address){
        return addr;
    }
}
//Incorrect way of overriding state variables: Redeclaring state variables in child contract
/*contract CH1 is P{
    address public addr = 0x0000000000000000000000000000000000000002;
    //throws error
}*/

//Correct way: Reassign state variables in parent contract using constructor of the child contract
/*contract CH2 is P{
    constructor() public{
        addr = 0x0000000000000000000000000000000000000003;
    }
}*/


