// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

import "./Cafe.sol";

interface ITest {
    function execute(address _submissionAddress) external returns (Cafe.TestResult memory);
}

