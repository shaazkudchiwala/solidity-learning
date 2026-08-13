// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// import "./_1_a_SimpleStorage.sol";  //includes SimpleStorage contract from SimpleStorage.sol as well
import {SimpleStorage} from "./_1_a_SimpleStorage.sol";


contract AddFive is SimpleStorage{
    function store(uint _favNumber) public override {
        favNumber = _favNumber + 5;     // We haven't declared favNumber, we've already inherited it. But we can only access it (read/write) if that variable is not set to private in the parent contract. 
    }
}