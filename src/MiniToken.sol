// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract MiniToken is ERC20, ERC20Burnable, Ownable {
    /// @param initialSupply Quantité initiale en tokens entiers (ex: 1_000_000)
    /// @param initialOwner Adresse qui recevra les tokens initiaux et les droits admin
    constructor(uint256 initialSupply, address initialOwner)
        ERC20("MiniToken", "MINI")
        Ownable(initialOwner)
    {
        _mint(initialOwner, initialSupply * 10 ** decimals());
    }

    /// @notice Crée de nouveaux tokens (réservé au propriétaire)
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }
}
