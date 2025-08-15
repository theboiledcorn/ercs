// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract ERC20Constructor {
    address public owner;

    function erc20Constructor() public {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner);
        _;
    }

    function transferOwnership(address newOwner) public onlyOwner {
        owner = newOwner;
    }
}
