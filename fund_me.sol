// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
import {PriceConverter} from "./price_converter.sol";

// gas used when deploying contract without constant or immutable variables - 783352 gas
// gas used when deploying contract with ,, ,, - 763003 gas
// saved 20349 gas
 
// execution gas cost when MINIMUM_USD is constant - 303 gas
// execution gas cost when MINIMUM_USD isnt ,, ,, - 2402 gas
contract FundMe {

    uint256 public constant MINIMUM_USD = 5e18;

    address[] public funders;
    mapping(address=> uint256) public addressToAmountFunded;

    using PriceConverter for uint256;

    address private immutable i_owner;

    modifier onlyOwner(){
        require(msg.sender == i_owner, "Not owner of this contract");
        _;
    }

    constructor(){
        i_owner = msg.sender;
    }

    function fund() public payable {
        require(msg.value.getConversionRate() > MINIMUM_USD, "Didnt send enough ETH");
        funders.push(msg.sender);
        addressToAmountFunded[msg.sender] = addressToAmountFunded[msg.sender] + msg.value;
    }

    function withdraw() public onlyOwner{
        // for loop - iterates through funders address type array, and 
        // sets amount for each funder in addressToAmountNeeded mapping to zero
        for(uint256 funderIndex; funderIndex < funders.length; funderIndex++){
            address funder = funders[funderIndex];
            addressToAmountFunded[funder] = 0;
        }

        // resetting funders to an array of zero size
        funders = new address[](0);
        //withdraw all funds
        /*
        //transfer
        payable(msg.sender).transfer(address(this).balance);
        //send
        bool sendSuccess = payable(msg.sender).send(address(this).balance);
        require(sendSuccess, "Send method failed");
        */
        //call
        (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "Call method failed");
    }
}