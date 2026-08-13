// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// import "./SimpleStorage.sol"
import {SimpleStorage} from "./_1_a_SimpleStorage.sol";


contract StorageFactory {
    
    SimpleStorage[] public listOfSimpleStorageSc;

    function createSimpleStorageSc () public {
        // SimpleStorage newSimpleStorage = new SimpleStorage();
        // listOfSimpleStorageSc.push(newSimpleStorage);

        listOfSimpleStorageSc.push(new SimpleStorage());
    }

    function SfStore(uint256 _index, uint256 _favNumber) public {
        listOfSimpleStorageSc[_index].store(_favNumber);    //used the functions of the SC SimpleStorage (just like class)
    }

    function SfGet(uint256 _index) public view returns(uint256) {
        return listOfSimpleStorageSc[_index].retrive();
    }
}