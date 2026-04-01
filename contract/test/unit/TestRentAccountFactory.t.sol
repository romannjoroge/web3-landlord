// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

import {Test} from "forge-std/Test.sol";
import {DeployRentAccountFactory} from "../../script/DeployRentAccountFactory.s.sol";
import {RentAccountFactory} from "../../src/RentAccountFactory.sol";
import {RentAccount} from "../../src/RentAccount.sol";

contract TestRentAccountFactory is Test {
    event RentAccountCreated(address indexed rentOwner);

    RentAccountFactory rentAccountFactory;
    address public RENT_OWNER = makeAddr("rent owner");
    address public RENT_CONTRIBUTOR = makeAddr("rent contributor");
    address public USER_2 = makeAddr("user 2");
    address public LANDLORD = makeAddr("landlord");
    uint256 public RENT_AMOUNT = 0.01 ether;
    uint256 public RENT_INTERVAL = 30 days;
    address public rentAccountAddress;

    function setUp() external {
        DeployRentAccountFactory deployRentAccountFactory = new DeployRentAccountFactory();
        rentAccountFactory = deployRentAccountFactory.run();
    }

    modifier rentAccountCreated() {
        // Arrange
        vm.prank(RENT_OWNER);
        
        // Act
        address[] memory contributors = new address[](1);
        contributors[0] = RENT_CONTRIBUTOR;
        rentAccountAddress = rentAccountFactory.createRentAccount(contributors, LANDLORD, RENT_AMOUNT, RENT_INTERVAL);
        _;
    }

    // CREATE RENT ACCOUNT TESTS

    function testRentOwnerCreateRentAccountContract() public {
        // Arrange
        vm.prank(RENT_OWNER);
        vm.expectEmit(true, true, false, false, address(rentAccountFactory));
        emit RentAccountCreated(RENT_OWNER);

        // Act
        address[] memory contributors = new address[](1);
        contributors[0] = RENT_CONTRIBUTOR;
        rentAccountAddress = rentAccountFactory.createRentAccount(contributors, LANDLORD, RENT_AMOUNT, RENT_INTERVAL);
        RentAccount rentAccount = RentAccount(rentAccountAddress);

        // Assert
        // A record matching owner and contributors to created rent account should be stored
        assert(rentAccountFactory.getRentAccountForTenant(RENT_OWNER) == rentAccountAddress);
        assert(rentAccountFactory.getRentAccountForTenant(RENT_CONTRIBUTOR) == rentAccountAddress);

        // Created rent account has stored rent owner, factory address, landlord account, contributors and rent amount
        assert(rentAccount.getContributor(0) == RENT_CONTRIBUTOR);
        assert(rentAccount.getRentOwner() == RENT_OWNER);
        assert(rentAccount.getRentAccountFactoryAddress() == address(rentAccountFactory));
        assert(rentAccount.getLandlordAddress() == LANDLORD);
        assert(rentAccount.getRentAmount() == RENT_AMOUNT);
        assert(rentAccount.getLastTimestamp() == block.timestamp);
        assert(rentAccount.getRentInterval() == RENT_INTERVAL);
    }

    function testCreateRentAccountFailIfRentOwnerAlreadyHasAccount() public rentAccountCreated {
        // Arrange / Assert
        vm.prank(RENT_OWNER);
        vm.expectRevert(abi.encodeWithSelector(RentAccountFactory.RentAccountFactory__RentOwnerAlreadyHasRentAccount.selector, RENT_OWNER, rentAccountAddress));

        // Act
        address[] memory contributors = new address[](1);
        contributors[0] = RENT_CONTRIBUTOR;
        rentAccountFactory.createRentAccount(contributors, LANDLORD, RENT_AMOUNT, RENT_INTERVAL);
    }

    function testCreateRentAccountFailIfContributorAlreadyHasAccount() public rentAccountCreated {
        // Arrange / Assert
        vm.prank(USER_2);
        vm.expectRevert(
            abi.encodeWithSelector(RentAccountFactory.RentAccountFactory__ContributorAlreadyPartOfRentAccount.selector, RENT_CONTRIBUTOR, rentAccountAddress)
        );

        // Act
        address[] memory contributors = new address[](1);
        contributors[0] = RENT_CONTRIBUTOR;
        rentAccountFactory.createRentAccount(contributors, LANDLORD, RENT_AMOUNT, RENT_INTERVAL);
    }
}
