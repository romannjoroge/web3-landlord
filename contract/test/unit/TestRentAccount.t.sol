// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

import {Test} from "forge-std/Test.sol";
import {RentAccount} from "../../src/RentAccount.sol";
import {RentAccountFactory} from "../../src/RentAccountFactory.sol";
import {DeployRentAccountFactory} from "../../script/DeployRentAccountFactory.s.sol";

contract TestRentAccount is Test {
    address public RENT_OWNER = makeAddr("rent owner");
    address public LANDLORD = makeAddr("landlord");
    address public RENT_CONTRIBUTOR = makeAddr("rent contributor");
    uint256 public constant RENT_AMOUNT = 0.01 ether;
    uint256 public constant RENT_INTERVAL = 30 days;

    RentAccount public rentAccount;
    RentAccountFactory public rentAccountFactory;

    function setUp() external{
        DeployRentAccountFactory deployRentAccountFactory = new DeployRentAccountFactory();
        rentAccountFactory = deployRentAccountFactory.run();

        // Create rent account
        vm.prank(RENT_OWNER);
        address[] memory contributors = new address[](1);
        contributors[0] = RENT_CONTRIBUTOR;
        address rentAccountAddress = rentAccountFactory.createRentAccount(contributors, LANDLORD, RENT_AMOUNT, RENT_INTERVAL);
        rentAccount = RentAccount(rentAccountAddress);
    }

    // MAKING PAYMENT TESTS
}
