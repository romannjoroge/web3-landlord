// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

import {RentAccount} from "./RentAccount.sol";

/**
 * @title RentAccountFactory
 * @author Roman Njoroge
 * @notice This contract manages the deployment and deletion of rent accounts. A rent owner can only have one
 *         rent account. Only the rent owner can delete a rent account.
 */
contract RentAccountFactory {
    /** Errors */
    error RentAccountFactory__RentOwnerAlreadyHasRentAccount(address rentOwner, address rentAccount);
    error RentAccountFactory__ContributorAlreadyPartOfRentAccount(address contributor, address rentAccount);

    /**
     * State Variables
     */
    mapping(address tenant => address rentAccount) private sTenantRentAccounts;

    /**
     * Events
     */
    event RentAccountCreated(address indexed rentOwner);

    /**
     * @notice The transaction sender is assumed to be rent owner. A rent owner can only be part of one rent account. The 
     * same is true for rent contributor
     * @param contributors Other tenants that will contribute to the rent
     * @param landlordAddress Address that will receive rent amount every month
     * @param rentAmount Amount of rent in ETH that should be paid
     */
    function createRentAccount(
        address[] 
        memory contributors, 
        address landlordAddress, 
        uint256 rentAmount,
        uint256 rentInterval
    )
        external
        returns (address)
    {
        // Checks
        // Make sure msg.sender is not part of another rent account
        address previousRentAccount = sTenantRentAccounts[msg.sender];
        if (previousRentAccount != address(0)) {
            revert RentAccountFactory__RentOwnerAlreadyHasRentAccount(msg.sender, previousRentAccount);
        }

        // Make sure contributors is not part of another rent account
        for (uint256 i = 0; i < contributors.length; i++) {
            address contributor = contributors[i];
            address previousContributorAddress = sTenantRentAccounts[contributor];
            if (previousContributorAddress != address(0)) {
                revert RentAccountFactory__ContributorAlreadyPartOfRentAccount(contributor, previousContributorAddress);
            }
        }

        // Effects
        // Deploying rent account contract for tenants
        RentAccount rentAccount = new RentAccount(msg.sender, contributors, rentAmount, landlordAddress, rentInterval);

        // Storing tenant details
        address rentAccountAddress = address(rentAccount);
        sTenantRentAccounts[msg.sender] = rentAccountAddress;
        for (uint256 i = 0; i < contributors.length; i++) {
            address contributor = contributors[i];
            sTenantRentAccounts[contributor] = rentAccountAddress;
        }

        // Emitting that rent account was created
        emit RentAccountCreated(msg.sender);
        return rentAccountAddress;
    }

    /**
     * Getters
     */
    function getRentAccountForTenant(address tenant) external view returns (address) {
        return sTenantRentAccounts[tenant];
    }
}
