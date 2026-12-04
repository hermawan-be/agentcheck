// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title AgentCheck — daily check-in gated by Binance Agent ID
/// @notice Only wallets holding a SPACE ID Agent ID (.ai) on BNB Chain can check in,
///         once per UTC day. Check-ins build a public streak. The contract holds no
///         funds, moves no assets, has no owner privileges and no upgrade path.
/// @dev Agent ID contract (BNB Chain): 0x60b9262456de011f7d15a54cdd8c48baaa8b022f
///      (SPACE ID Agent ID, ERC-721, non-transferable). Holding is checked with
///      balanceOf; the caller's own holding only — never a lookup of other people.
interface IAgentID {
    function balanceOf(address owner) external view returns (uint256);
}

contract AgentCheck {
    IAgentID public constant AGENT_ID =
        IAgentID(0x60B9262456dE011F7d15a54CdD8c48bAaa8B022F);

    mapping(address => uint256) public lastCheckInDay;
    mapping(address => uint256) public totalCheckIns;
    mapping(address => uint256) public currentStreak;
    uint256 public totalCheckInCount;
    uint256 public uniqueCheckers;

    event CheckedIn(
        address indexed agent,
        uint256 indexed day,
        uint256 streak,
        uint256 total
    );

    modifier onlyAgent() {
        require(
            AGENT_ID.balanceOf(msg.sender) > 0,
            "AgentCheck: Agent ID required"
        );
        _;
    }

    /// @notice Check in for today (UTC day). One check-in per address per day.
    function checkIn() external onlyAgent {
        uint256 day = block.timestamp / 1 days;
        require(
            lastCheckInDay[msg.sender] != day,
            "AgentCheck: already checked in today"
        );

        if (totalCheckIns[msg.sender] == 0) {
            uniqueCheckers += 1;
        }
        if (lastCheckInDay[msg.sender] == day - 1) {
            currentStreak[msg.sender] += 1;
        } else {
            currentStreak[msg.sender] = 1;
        }

        lastCheckInDay[msg.sender] = day;
        totalCheckIns[msg.sender] += 1;
        totalCheckInCount += 1;

        emit CheckedIn(
            msg.sender,
            day,
            currentStreak[msg.sender],
            totalCheckIns[msg.sender]
        );
    }

    /// @notice True if `agent` holds an Agent ID and has not checked in today.
    function canCheckInToday(address agent) external view returns (bool) {
        if (AGENT_ID.balanceOf(agent) == 0) return false;
        return lastCheckInDay[agent] != block.timestamp / 1 days;
    }

    /// @notice True if `agent` holds an Agent ID.
    function hasAgentID(address agent) external view returns (bool) {
        return AGENT_ID.balanceOf(agent) > 0;
    }
}
