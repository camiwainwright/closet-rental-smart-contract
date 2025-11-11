// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract ClosetRental {
    address public owner;
    bool public paused;
    uint256 public nextItemId;

    struct Item {
        string name;
        string size;
        string uri;
        address payable lender;
        uint256 dailyPriceWei;
        bool listed;
        address renter;
        uint256 rentedUntil;
        uint256 totalEarnedWei;
    }

    mapping(uint256 => Item) public items;
    uint256 public contractBalance;

    event ItemListed(uint256 indexed itemId, address indexed lender, string name, uint256 dailyPriceWei);

    constructor() {
        owner = msg.sender;
        paused = false;
    }
}
