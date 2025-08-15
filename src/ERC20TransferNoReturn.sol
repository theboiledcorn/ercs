// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract ERC20TransferNoReturn {
    mapping(address account => uint256) private balanceOf;
    mapping(address account => mapping(address spender => uint256)) private allowed;

    string public NAME;
    string public SYMBOL;
    uint8 public DECIMALS;

    function transfer(address _to, uint256 _value) public {
        if (balanceOf[msg.sender] < _value) revert();           // Check if the sender has enough
        if (balanceOf[_to] + _value < balanceOf[_to]) revert(); // Check for overflows
        balanceOf[msg.sender] -= _value;                     // Subtract from the sender
        balanceOf[_to] += _value;                            // Add the same to the recipient
    }

    function approve(address _spender, uint _value) public {
        allowed[msg.sender][_spender] = _value;
    }

    function transferFrom(address _from, address _to, uint _value) public {
        uint _allowance = allowed[_from][msg.sender];
        balanceOf[_to] += (_value);
        balanceOf[_from] -= (_value);
        allowed[_from][msg.sender] = _allowance - (_value);
    }
}