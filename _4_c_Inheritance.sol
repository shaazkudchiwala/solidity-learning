// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

// import "./_4_a_SimpleStorage.sol";
import {SimpleStorage} from "./_4_a_SimpleStorage.sol";

contract AddFiveStorage is SimpleStorage {  //inheritance
    function store(uint256 _favoriteNumber) public override {
        myFavoriteNumber = _favoriteNumber + 5;
    }
}