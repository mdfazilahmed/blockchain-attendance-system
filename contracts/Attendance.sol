// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/// @title Simple Attendance Contract
/// @notice Very small example to let addresses mark attendance for a given date string
contract Attendance {
    // date string => address => bool
    mapping(string => mapping(address => bool)) private attendance;
    // date string => addresses who marked (basic array for demo; not gas efficient)
    mapping(string => address[]) private attendees;

    event Marked(address indexed who, string date);

    /// @notice Mark attendance for the provided date string
    function mark(string calldata date) external {
        require(!attendance[date][msg.sender], "Already marked");
        attendance[date][msg.sender] = true;
        attendees[date].push(msg.sender);
        emit Marked(msg.sender, date);
    }

    /// @notice Check whether an address marked attendance for date
    function hasMarked(string calldata date, address who) external view returns (bool) {
        return attendance[date][who];
    }

    /// @notice Get number of attendees for date
    function count(string calldata date) external view returns (uint256) {
        return attendees[date].length;
    }

    /// @notice Get attendee by index for date
    function attendeeAt(string calldata date, uint256 index) external view returns (address) {
        require(index < attendees[date].length, "Index out of bounds");
        return attendees[date][index];
    }
}
