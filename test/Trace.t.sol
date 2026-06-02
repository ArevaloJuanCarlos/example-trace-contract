// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Trace} from "../src/Trace.sol";

contract TraceTest is Test {
    Trace trace;

    function setUp() public {
        trace = new Trace();
    }
}
