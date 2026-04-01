// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

contract RentAccount {
    address private immutable I_RENT_OWNER;
    address[] private sContributors;
    uint256 private immutable I_RENT_AMOUNT;
    address private immutable I_LANDLORD_ADDRESS;
    address private immutable I_RENT_ACCOUNT_FACTORY_ADDRESS;
    uint256 private immutable I_RENT_INTERVAL;
    uint256 private sLastTimestamp;

    constructor(
        address rentOwner, 
        address[] memory contributors, 
        uint256 rentAmount, 
        address landlord,
        uint256 rentInterval
    ) {
        I_RENT_OWNER = rentOwner;
        I_RENT_INTERVAL = rentInterval;
        I_RENT_AMOUNT = rentAmount;
        I_LANDLORD_ADDRESS = landlord;
        I_RENT_ACCOUNT_FACTORY_ADDRESS = msg.sender;

        sContributors = contributors;
        sLastTimestamp = block.timestamp;
    }

    /**
     * Getter Functions
     */
    function getRentOwner() external view returns (address) {
        return I_RENT_OWNER;
    }

    function getContributor(uint256 index) external view returns (address) {
        return sContributors[index];
    }

    function getRentAmount() external view returns (uint256) {
        return I_RENT_AMOUNT;
    }

    function getLandlordAddress() external view returns (address) {
        return I_LANDLORD_ADDRESS;
    }

    function getRentAccountFactoryAddress() external view returns (address) {
        return I_RENT_ACCOUNT_FACTORY_ADDRESS;
    }

    function getLastTimestamp() external view returns (uint256) {
        return sLastTimestamp;
    }

    function getRentInterval() external view returns (uint256) {
        return I_RENT_INTERVAL;
    }
}
