// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

// Contract Address on Remix VM: 0xDA0bab807633f07f013f94DD0E6A4F96F8742B53
// Contract Address on Sepolia Testnet: 0xe22ac4c41e63184631da03680463adb3235ba4ff


contract ArraysAndStructs {
    
    mapping (string => uint) public nameToFavnumber;

    // Person is now a datatype
    struct Person {
        uint favNumber;
        string name;
    }

    // Creating Variable of the Person Datatype:
    // Person public p1 = Person(123, "Sahil");
    // OR
    // Person public p1 = Person({favNumber: 123, name: "Sahil"});

    // Array of Person Datatype
    Person[3] public listOfPeople;  //static array
    Person[] public listOfPersons; //dynamic array

    function createPeople(uint _favNumber, string memory _name) public {
        Person memory p = Person(_favNumber, _name);
        listOfPeople[0] = p;
    }


    function createPersons(uint _favNumber, string memory _name) public {
        // Person memory p = Person(_favNumber, _name);
        // listOfPersons.push(p);
        //OR
        listOfPersons.push( Person(_favNumber, _name) );

        nameToFavnumber[_name] = _favNumber;
    }


    // Types of variable locations (determine data location):
    // memory(temp variable that can be modified) (scope: within function), 
    // calldata(temp variable that can't be modified) (scope: within function),
    // storage(permanent variable)

    // Note (Variable Types):
    // 1) Special: Array, Structs, Strings or Mapping Types (type(Data Location) can be declared)
    // 2) Primitive: uint, etc (Can't)
    
}




// ABI: [
//   {
//     "inputs": [
//       {
//         "internalType": "uint256",
//         "name": "_favNumber",
//         "type": "uint256"
//       },
//       {
//         "internalType": "string",
//         "name": "_name",
//         "type": "string"
//       }
//     ],
//     "name": "createPeople",
//     "outputs": [],
//     "stateMutability": "nonpayable",
//     "type": "function"
//   },
//   {
//     "inputs": [
//       {
//         "internalType": "uint256",
//         "name": "_favNumber",
//         "type": "uint256"
//       },
//       {
//         "internalType": "string",
//         "name": "_name",
//         "type": "string"
//       }
//     ],
//     "name": "createPersons",
//     "outputs": [],
//     "stateMutability": "nonpayable",
//     "type": "function"
//   },
//   {
//     "inputs": [
//       {
//         "internalType": "uint256",
//         "name": "",
//         "type": "uint256"
//       }
//     ],
//     "name": "listOfPeople",
//     "outputs": [
//       {
//         "internalType": "uint256",
//         "name": "favNumber",
//         "type": "uint256"
//       },
//       {
//         "internalType": "string",
//         "name": "name",
//         "type": "string"
//       }
//     ],
//     "stateMutability": "view",
//     "type": "function"
//   },
//   {
//     "inputs": [
//       {
//         "internalType": "uint256",
//         "name": "",
//         "type": "uint256"
//       }
//     ],
//     "name": "listOfPersons",
//     "outputs": [
//       {
//         "internalType": "uint256",
//         "name": "favNumber",
//         "type": "uint256"
//       },
//       {
//         "internalType": "string",
//         "name": "name",
//         "type": "string"
//       }
//     ],
//     "stateMutability": "view",
//     "type": "function"
//   },
//   {
//     "inputs": [
//       {
//         "internalType": "string",
//         "name": "",
//         "type": "string"
//       }
//     ],
//     "name": "nameToFavnumber",
//     "outputs": [
//       {
//         "internalType": "uint256",
//         "name": "",
//         "type": "uint256"
//       }
//     ],
//     "stateMutability": "view",
//     "type": "function"
//   }
// ]