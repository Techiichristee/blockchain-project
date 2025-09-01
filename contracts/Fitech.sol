// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract Fitech is ERC20, Ownable {
  constructor (
    address initialOwner
  ) ERC20("Fitech", "FIT") Ownable(initialOwner) {
    }
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
    
    
}


