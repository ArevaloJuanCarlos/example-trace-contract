// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract Trace {
    struct TraceEntry {
        string hash;
        string signature;
    }

    TraceEntry[] public trace;

    function addTraceEntry(string calldata _hash, string calldata _signature) external {
        trace.push(TraceEntry(_hash, _signature));
    }

    function getTraceLength() external view returns (uint256) {
        return trace.length;
    }

    function getTraceEntry(uint256 index) external view returns (string memory, string memory) {
        require(index < trace.length, "Index out of bounds");
        TraceEntry storage entry = trace[index];
        return (entry.hash, entry.signature);
    }
}
