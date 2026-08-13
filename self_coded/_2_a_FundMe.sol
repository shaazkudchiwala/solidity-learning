// I - Fund
// 1) Allow all to doante funds. (f = fund)
// 2) Set Min amount to donate. Amount greater than 5$.
//      2.1) Create Library PriceConverterSelf (later after testing).
//          2.1.1) Use chainlink oracle to get Eth to Usd current value. (f = getPrice)
//          2.1.2) Price Conversion of our msg.value (f = ethToUsd)
//      2.2) Revert if condition not met.
// II - Withdraw
// 3) Allow withdrawal public. (f = withdraw)
// 4) Withdrawal can only be done by specific users/ deployer of the sc. (Modifier = onlyOwner)


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {PriceConverterSelf} from "./_2_b_PriceConverter.sol";


contract FundMe {
    using PriceConverterSelf for uint256;

    
    uint256 public MINIMUM_USD = 5e18;   //5$ x 18 unnecessary decimals
    
    address public immutable i_owner;
    address public immutable i_admin = 0x96275b341F41164f12366984e5592D394b89D402;

    address[] public listOfFunders;
    mapping (address => uint256) public fundersToTotalAmountFunded;

    
    constructor() {
        i_owner = msg.sender;
    }
    
    function fund() public payable {
        require( ((msg.value).ethToUsd()) >= MINIMUM_USD, "Didn't send enough ETH. Transaction reverted."); // msg.value is always in wei i.e. eth value into 18 unnecessary decimals.
        listOfFunders.push(msg.sender);
        fundersToTotalAmountFunded[msg.sender] += msg.value;
    }

    function withdraw() public onlyOwner onlyAdmin {    //OnlyOwner modifier later
        // require(msg.sender == owner, "Must be Owner");
        
        // withdraw funds methods:
        // m1: transfer, m2: send, m3: call
        // payable(msg.sender).transfer(address(this).balance);    //here sender is basically the person calling withdraw function.

        // // send
        // bool sendSuccess = payable(msg.sender).send(address(this).balance);
        // require(sendSuccess, "Send failed");

        // call
        (bool callSuccess,) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "Call failed");
        
        // ---

        //emptying mapping
        for (uint256 i=0; i<listOfFunders.length; i++) {

            address funder = listOfFunders[i];
            fundersToTotalAmountFunded[funder] = 0;
        }

        //emptying array
        listOfFunders = new address[](0);
    }

    // ---

    modifier onlyOwner() {
        require(msg.sender == i_owner);
        _;
    }

    modifier onlyAdmin() {
        require(msg.sender == i_admin);
        _;
    }

    fallback() external payable {
        fund();
    }

    receive() external payable {
        fund();
    }

}


// // ABI of the above contract:
// [
//   {
//     "inputs": [],
//     "name": "fund",
//     "outputs": [],
//     "stateMutability": "payable",
//     "type": "function"
//   },
//   {
//     "inputs": [],
//     "stateMutability": "nonpayable",
//     "type": "constructor"
//   },
//   {
//     "stateMutability": "payable",
//     "type": "fallback"
//   },
//   {
//     "inputs": [],
//     "name": "withdraw",
//     "outputs": [],
//     "stateMutability": "nonpayable",
//     "type": "function"
//   },
//   {
//     "stateMutability": "payable",
//     "type": "receive"
//   },
//   {
//     "inputs": [
//       {
//         "internalType": "address",
//         "name": "",
//         "type": "address"
//       }
//     ],
//     "name": "fundersToTotalAmountFunded",
//     "outputs": [
//       {
//         "internalType": "uint256",
//         "name": "",
//         "type": "uint256"
//       }
//     ],
//     "stateMutability": "view",
//     "type": "function"
//   },
//   {
//     "inputs": [],
//     "name": "i_admin",
//     "outputs": [
//       {
//         "internalType": "address",
//         "name": "",
//         "type": "address"
//       }
//     ],
//     "stateMutability": "view",
//     "type": "function"
//   },
//   {
//     "inputs": [],
//     "name": "i_owner",
//     "outputs": [
//       {
//         "internalType": "address",
//         "name": "",
//         "type": "address"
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
//     "name": "listOfFunders",
//     "outputs": [
//       {
//         "internalType": "address",
//         "name": "",
//         "type": "address"
//       }
//     ],
//     "stateMutability": "view",
//     "type": "function"
//   },
//   {
//     "inputs": [],
//     "name": "MINIMUM_USD",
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