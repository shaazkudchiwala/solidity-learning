// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract SimpleStorage {
    uint256 internal favNumber;  //try: public/private (if this is public, retrive function isn't really needed)

    function store(uint256 _favNumber) public virtual { //virtual: allows this function to be overridden in a child contract
        favNumber = _favNumber;
    }

    function retrive() public view returns(uint256) {
        return favNumber;
    }

}

contract Mapping {  // try: is SimpleStorage (Inheritance)
    mapping (string name => uint256 favNumber) public nameToFavnumber;  //try: public/private
    function newDict(string memory _name, uint256 _favNumber) public {
        nameToFavnumber[_name] = _favNumber;
    }
}