// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

// ---


// 1. Calling a Function Inside the Same Contract (Internal Call)
// You can call it directly by name without specifying the contract address.

contract MyContract {
    uint public value;

    // Public function
    function setValue(uint _value) public {
        value = _value;
    }

    // Internal function
    function doubleValue() internal {
        value = value * 2;
    }

    // Public function calling an internal function
    function setAndDouble(uint _value) public {
        setValue(_value); // internal call to public function
        doubleValue();    // internal call to internal function
    }
}

// ✅ Note: Internal calls are compiled as jumps in EVM and are cheaper than external calls 


// ---


// 2. Calling a Function from Another Contract (External Call)
// You need the contract address and an interface or contract reference.


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract A {
    uint public num;

    function setNum(uint _num) public {
        num = _num;
    }
}

contract B {
    function callSetNum(address _contractA, uint _num) public {
        A(_contractA).setNum(_num); // external call
    }
}

// ✅ Note: External calls use message calls and cost more gas than internal calls 


// 3. Calling a Function with Parameters
// You pass arguments in the same order as defined.

pragma solidity ^0.8.26;

contract Calculator {
    function add(uint a, uint b) public pure returns (uint) {
        return a + b;
    }
}

// Call from another contract:

Calculator calc = Calculator(calcAddress);
uint sum = calc.add(5, 10);


// ---


// 4. Calling a Function from JavaScript (web3.js / ethers.js)
// Example with ethers.js:

// Javascript

// const contract = new ethers.Contract(contractAddress, abi, signer);
// await contract.setValue(42); // sends a transaction
// const val = await contract.value(); // calls a view function (no gas)
// Key Points
// Internal call: functionName(args) — cheaper, no address needed.
// External call: Contract(address).functionName(args) — requires address.
// View/Pure functions can be called without gas if called locally.
// State-changing functions require a transaction and gas.