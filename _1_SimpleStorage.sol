// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;


contract SimpleStorage {

    uint256 favNumber;

    function store(uint256 _favNumber) public {
        favNumber = _favNumber;
    }

    // view: disables modification of BLockchain State
    function retrive() view public returns(uint256){
        return favNumber;
    }

    //pure: No interaction allowed with storage or blockchain
    function ret() pure public returns(uint){
        return 7;
    }

}

 