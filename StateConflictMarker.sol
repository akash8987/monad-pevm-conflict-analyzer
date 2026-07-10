// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

/**
 * @title StateConflictMarker
 * @dev Simple testing architecture exposing conflicting storage lanes to stress-test off-chain analyzers.
 */
contract StateConflictMarker {

    uint256 public heavilyContestedGlobalCounter;
    mapping(address => uint256) public nonConflictingUserBalances;

    event ConflictLogged(address indexed sender, bool isContested);

    /**
     * @notice Intentionally forces a global write conflict to test analyzer detection loops.
     */
    function triggerContestedStateWrite() external {
        heavilyContestedGlobalCounter++;
        emit ConflictLogged(msg.sender, true);
    }

    /**
     * @notice Accesses isolated user storage footprints to enable clean parallel lanes.
     */
    function triggerIsolatedStateWrite(uint256 amount) external {
        nonConflictingUserBalances[msg.sender] = amount;
        emit ConflictLogged(msg.sender, false);
    }
}
