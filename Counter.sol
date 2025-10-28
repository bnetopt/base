## test base
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Counter {
    uint256 public count;

    event CounterIncremented(address indexed sender, uint256 newCount);

    function increment() public {
        count += 1;
        emit CounterIncremented(msg.sender, count);
    }

    function getCount() public view returns (uint256) {
        return count;
    }
}
