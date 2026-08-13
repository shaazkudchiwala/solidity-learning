// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// Libraries are similar to contracts, but you can't declare any state variables and you can't send ether.
// A library is embedded into the contract if all library functions are internal.
// Otherwise the library must be deployed and then linked before the contract is deployed.


import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
// https://github.com/smartcontractkit/chainlink-evm/blob/develop/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol


library PriceConverterSelf {

    /**
   * Network: Sepolia
   * Aggregator: ETH/USD
   * Address: 0x694AA1769357215DE4FAC081bf1f309aDC325306
   */

    function decimal() internal view returns(uint8){
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).decimals();
        // Output: 8
    }

    // Modified function getChainlinkDataFeedLatestAnswer():
    function getPrice() internal view returns(uint256) {  //internal later
        AggregatorV3Interface dataFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);

        (,int256 answer,,,) = dataFeed.latestRoundData();
        
        return (uint256(answer)*10000000000);     //typecasting and multiplying with 10 decimals
    }

    function ethToUsd(uint256 ethAmount) internal view returns (uint256) { //internal later    
        uint256 OneEthInUsd = getPrice();
        uint256 convertedValue = ( (ethAmount * OneEthInUsd) / 1000000000000000000 ) ;
        return convertedValue;  //return USD value of msg.value with 18 unnecessary decimals
    }

    function getVersion() internal view returns(uint256){
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).version();
    }
    

    // // Actual Function in the docs. We'll modify it according to our purpose (f = getPrice).
    // function getChainlinkDataFeedLatestAnswer() public view returns (int256) {
    //     (
    //     /* uint80 roundId */
    //     ,
    //     int256 answer,
    //     /*uint256 startedAt*/
    //     ,
    //     /*uint256 updatedAt*/
    //     ,
    //     /*uint80 answeredInRound*/

    //     ) = dataFeed.latestRoundData();
        
    //     return answer;
    // }

}