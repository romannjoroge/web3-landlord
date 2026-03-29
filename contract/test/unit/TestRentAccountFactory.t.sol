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
    address public LANDLORD = makeAddr("landlord");
    uint256 public RENT_AMOUNT = 0.01 ether;

    function setUp() external {
        DeployRentAccountFactory deployRentAccountFactory = new DeployRentAccountFactory();
        rentAccountFactory = deployRentAccountFactory.run();
    }

    function testRentOwnerCreateRentAccountContract() public {
        // Arrange
        vm.prank(RENT_OWNER);
        vm.expectEmit(true, true, false, false, address(rentAccountFactory));
        emit RentAccountCreated(RENT_OWNER);

        // Act
        address[] memory contributors = new address[](1);
        contributors[0] = RENT_CONTRIBUTOR;
        address rentAccountAddress = rentAccountFactory.createRentAccount(
            contributors,
            LANDLORD,
            RENT_AMOUNT
        );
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
    }
}