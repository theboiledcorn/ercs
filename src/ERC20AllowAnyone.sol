// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {ERC20} from "openzeppelin-contracts/token/ERC20/ERC20.sol";

contract ERC20AllowAnyone is ERC20 {
    mapping(address account => uint256) private _balances;
    mapping(address account => mapping(address spender => uint256)) private _allowances;

    constructor() ERC20("Token", "TKN") {}

    function transferFrom(address _from, address _to, uint256 _value) public override returns (bool success) {
        /// same as above
        require(_to != address(0));
        require(_balances[_from] >= _value);
        require(_balances[_to] + _value > _balances[_to]);

        uint previousBalances = _balances[_from] + _balances[_to];
        _balances[_from] -= _value;
        _balances[_to] += _value;
        _allowances[_from][msg.sender] -= _value;
        emit Transfer(_from, _to, _value);
        assert(_balances[_from] + _balances[_to] == previousBalances);

        return true;
    }

    function approve(address _spender, uint _amount) public override returns (bool success) {
        // approval amount cannot exceed the balance
        require ( _balances[msg.sender] >= _amount );
        // update allowed amount
        _allowances[msg.sender][_spender] = _amount;
        // log event
        emit Approval(msg.sender, _spender, _amount);
        return true;
    }
}
