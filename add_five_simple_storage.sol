//SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {SimpleStorage} from  "./simple_storage.sol";

contract AddFiveSimpleStorage is SimpleStorage{
    // using overide to override functionality from virtual function 
    // store() from base/parent class(SimpleStorage)
	function store(uint256 _favoriteNum) public override {
        myfavoriteNum = _favoriteNum + 5;
    }
}