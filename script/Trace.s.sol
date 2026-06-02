// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {Trace} from "../src/Trace.sol";

contract TraceScript is Script {
    Trace public trace;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        trace = new Trace();

        vm.stopBroadcast();
    }
}
