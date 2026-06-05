// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract QuestBadge {

    mapping(address => uint256) public badges;

    event BadgeAwarded(
        address indexed user,
        uint256 badgeId
    );

    function awardBadge(
        address user,
        uint256 badgeId
    ) public {

        badges[user] = badgeId;

        emit BadgeAwarded(
            user,
            badgeId
        );
    }
}