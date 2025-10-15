// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {Greeter} from "../src/Counter.sol";

contract GreeterTest is Test {
    Greeter greeter;

    function setUp() public {
        greeter = new Greeter("Hello, World!");
    }

    function testGreet() public {
        assertEq(greeter.greet(), "Hello, World!");
    }

    function testSetGreeting() public {
        greeter.setGreeting("New Greeting");
        assertEq(greeter.greet(), "New Greeting");
    }
}
