// 1) Get funds from users
// 2) Allow withdraw by owner of sc
// 3) Set a min funding amount for users, but in USD

// Visit: https://github.com/smartcontractkit/chainlink-brownie-contracts/blob/main/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";


contract FundMe {

    uint public minimumUSD = 5e18;
    address public owner;
    address[] public funders;
    mapping ( address => uint256 ) public addressToTotalAmountFunded;

    constructor() {
        owner = msg.sender;   //one who deploys the sc.
    }

    function fund() public payable {
        require( (EthToUsd(msg.value)) >= minimumUSD, "Didn't send enough ETH.");    //msg.value is the amount of eth sent to the contract in wei.
        
        funders.push(msg.sender);
        addressToTotalAmountFunded[msg.sender] += msg.value;
    }

    function withdraw() public onlyOwner {
        //only owner should be able to call
        // require(msg.sender == owner, "Must be Owner");
        
        // msg.sender = address
        // payable(msg.sender) = payable address
        // this = this contract
        // .balance = balance of (address) called from blockchain

        // withdraw funds methods:
        // m1: transfer, m2: send, m3: call
        // payable(msg.sender).transfer(address(this).balance);    //here sender is basically the person calling withdraw function.

        // // send
        // bool sendSuccess = payable(msg.sender).send(address(this).balance);
        // require(sendSuccess, "Send failed");

        // call (recommended)
        (bool callSuccess,) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "Call failed");

        // ---

        //emptying mapping
        for (uint256 i=0; i<funders.length; i++) {

            address funder = funders[i];
            addressToTotalAmountFunded[funder] = 0;
        }

        //emptying array
        funders = new address[](0);
    }

    // ---

    function getVersion() public view returns(uint256){
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).version();
    }
    
    function decimal() public view returns (uint8) {
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).decimals();
        // 8
    }

    function getPrice() public view returns (uint256) {
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);

        (,int256 answer,,,) = priceFeed.latestRoundData();
        // returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);
        // answer = price of ETH in terms of USD
        return uint256(answer)*1e10;

        // msg.value = price in ETH x 18 unnecessary decimals
        // answer = price in USD x 8 unnecessary decimals
        // Hence to match, we'll multiple 10 decimals to answer. To compare.

        // This function returns the value of 1ETH in USD (considering the 18 decimals).
    }  

    function EthToUsd(uint256 _msgValue) internal view returns (uint256) {
        uint256 oneEthInUsd = getPrice();
        uint256 msgValueInUsd = (_msgValue * oneEthInUsd) / 1e18;

        return msgValueInUsd;
    }


    modifier onlyOwner(){
        require(msg.sender == owner, "Must be Owner");
        _;
    }

}