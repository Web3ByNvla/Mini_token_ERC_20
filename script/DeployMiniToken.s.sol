// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {MiniToken} from "../src/MiniToken.sol";

contract DeployMiniToken is Script {
    uint256 public constant INITIAL_SUPPLY = 1_000_000;

    function run() external returns (MiniToken token) {
        address deployer = vm.addr(vm.envUint("PRIVATE_KEY"));

        vm.startBroadcast(vm.envUint("PRIVATE_KEY"));
        token = new MiniToken(INITIAL_SUPPLY, deployer);
        vm.stopBroadcast();
    }
}
