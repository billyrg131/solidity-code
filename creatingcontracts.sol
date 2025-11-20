/ SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Car{
    string public model;
    address public owner;
    constructor(string memory _model, address _owner) public payable {
        model = _model;
        owner = _owner;
    }
}

contract CarFactory{
    //Manage all new contract in an array of type of the contract they were created
    Car[] public cars;
    //Creating a new contract inside another contract
    function create(string memory _model) public{
        Car car = new Car(_model, address(this));
        cars.push(car);
    }

    function createAndSendEther(string memory _model, address _owner) public payable {
        Car car = (new Car) {value: msg.value}(_model, _owner);
        cars.push(car);
    }
    function returnNewContractList() public view returns(Car[] memory){
        return cars;
    }
}
