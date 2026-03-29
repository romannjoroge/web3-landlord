// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

import {Script} from "forge-std/Script.sol";
import {RentAccountFactory} from "../src/RentAccountFactory.sol";

contract DeployRentAccountFactory is Script {
    function run() public returns (RentAccountFactory) {
        return deployContract();
    }

    function deployContract() internal returns (RentAccountFactory) {
        vm.startBroadcast();
        RentAccountFactory rentAccountFactory = new RentAccountFactory();
        vm.stopBroadcast();
        return rentAccountFactory;
    }
}
