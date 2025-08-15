// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract ERC20ApproveProxy {
    mapping(address => mapping(address => uint256)) public allowed;
    mapping(address => uint256) public balanceOf;
    mapping(address => uint256) public nonces;

    string public name = "ERC20ApproveProxy";
    string public symbol = "EAP";

    function approve(address spender, uint256 amount) external returns (bool) {
        address from = msg.sender;

        uint256 nonce = nonces[from];

        _approve(from, spender, amount, nonce);

        return true;
    }

    function approveProxy(address _from, address _spender, uint256 _value, uint8 _v, bytes32 _r, bytes32 _s)
        public
        returns (bool)
    {
        uint256 nonce = nonces[_from];
        bytes32 hash = keccak256(abi.encodePacked(_from, _spender, _value, nonce, name));
        if (_from != ecrecover(hash, _v, _r, _s)) revert();

        _approve(_from, _spender, _value, nonce);

        return true;
    }

    function _approve(address _from, address _spender, uint256 _value, uint256 nonce) internal {
        allowed[_from][_spender] = 0;
        allowed[_from][_spender] = _value;
        nonces[_from] = nonce + 1;
    }
}
