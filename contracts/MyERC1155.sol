// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./interfaces/ERC1155.sol";

contract MyERC1155 is ERC1155 {
    mapping(uint256 => mapping(address => uint256)) private _balances;

    function mint(address to, uint256 id, uint256 amount) external {
        require(to != address(0), "Can't mint to zero address");

        _balances[id][to] += amount;

        emit TransferSingle(msg.sender, address(0), to, id, amount);
    }

    function balanceOf(address account, uint256 id) public view override returns (uint256) {
        return _balances[id][account];
    }

    function safeTransferFrom(
        address from,
        address to,
        uint256 id,
        uint256 amount
    ) public override {
        require(from == msg.sender, "Not owner");
        require(to != address(0), "Zero address");
        require(_balances[id][from] >= amount, "Not enough tokens");

        _balances[id][from] -= amount;
        _balances[id][to] += amount;

        emit TransferSingle(msg.sender, from, to, id, amount);
    }
}
