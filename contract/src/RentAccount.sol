// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

contract RentAccount {
    address immutable private I_RENT_OWNER;
    address[] private sContributors;
    uint256 immutable private I_RENT_AMOUNT;
    address immutable I_LANDLORD_ADDRESS;
    address immutable I_RENT_ACCOUNT_FACTORY_ADDRESS;

    /** Getter Functions */
    function getRentOwner() external view returns(address) {
        return I_RENT_OWNER;
    }

    function getContributor(uint256 index) external view returns(address) {
        return sContributors[index];
    }

    function getRentAmount() external view returns(uint256) {
        return I_RENT_AMOUNT;
    }

    function getLandlordAddress() external view returns(address) {
        return I_LANDLORD_ADDRESS;
    }

    function getRentAccountFactoryAddress() external view returns(address) {
        return I_RENT_ACCOUNT_FACTORY_ADDRESS;
    }
}