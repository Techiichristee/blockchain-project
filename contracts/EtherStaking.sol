// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol"; // ERC20 Token Interface
import "@openzeppelin/contracts/access/Ownable.sol"; // Ownership Management
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol"; // Reentrancy Protection

contract EtherStaking is Ownable, ReentrancyGuard {
    IERC20 public fitechToken; // ERC20 Token for rewards
    uint256 public rewardRate = 150; // Reward rate (Fitech tokens per Ether staked)
    uint256 public stakingDuration = 7 days; // Minimum staking period

    struct Stake {
        uint256 amount;
        uint256 startTime;
    }

    mapping(address => Stake) public stakes;

    event Staked(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount, uint256 reward);
    event RewardRateUpdated(uint256 newRate);
    event StakingDurationUpdated(uint256 newDuration);

    constructor(address _fitechToken) Ownable(msg.sender) {
        fitechToken = IERC20(_fitechToken);
    }

    function stakeEther() external payable {
        require(msg.value > 0, "Must stake nonzero Ether");
        require(stakes[msg.sender].amount == 0, "Already staked");

        stakes[msg.sender] = Stake(msg.value, block.timestamp);
        emit Staked(msg.sender, msg.value);
    }

    function withdraw() external nonReentrant {
        Stake memory userStake = stakes[msg.sender];
        require(userStake.amount > 0, "No stake found");
        require(block.timestamp >= userStake.startTime + stakingDuration, "Staking period not yet over");

        uint256 rewardAmount = userStake.amount * rewardRate;

        // **State update before transferring funds (prevents reentrancy attack)**
        delete stakes[msg.sender];

        require(fitechToken.transfer(msg.sender, rewardAmount), "Token transfer failed");
        payable(msg.sender).transfer(userStake.amount);

        emit Withdrawn(msg.sender, userStake.amount, rewardAmount);
    }

    function updateRewardRate(uint256 _newRate) external onlyOwner {
        rewardRate = _newRate;
        emit RewardRateUpdated(_newRate);
    }

    function updateStakingDuration(uint256 _newDuration) external onlyOwner {
        stakingDuration = _newDuration;
        emit StakingDurationUpdated(_newDuration);
    }
}