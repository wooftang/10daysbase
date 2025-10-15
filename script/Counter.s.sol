// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Greeter} from "../src/Counter.sol";
import "forge-std/Script.sol";

contract GreeterScript is Script {
    function run() external {
        vm.startBroadcast();
        new Greeter("Hello, World!");
        vm.stopBroadcast();
    }
}

