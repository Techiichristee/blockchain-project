// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;



contract GiveAway {
  uint256 price_pool = 100_000;
  uint256 rewardAmmount = 10_000;
  uint8 winners = 10;


  mapping (address => bool) public winner;


  function participate() external{
    require (winners < 11, "bounty have been exhausted");
  }



}