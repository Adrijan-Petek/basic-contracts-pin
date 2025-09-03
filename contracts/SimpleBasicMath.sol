// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

interface IBasicContractTest {
    function adder(uint _a, uint _b) external returns (uint result, bool success);
    function subtractor(uint _a, uint _b) external returns (uint result, bool success);
}

contract SimpleBasicMath is IBasicContractTest {
    function adder(uint _a, uint _b) external pure override returns (uint result, bool success) {
        unchecked {
            result = _a + _b;
            // Check for overflow: if result < _a, then overflow occurred
            success = (result >= _a);
        }
    }

    function subtractor(uint _a, uint _b) external pure override returns (uint result, bool success) {
        if (_a >= _b) {
            result = _a - _b;
            success = true;
        } else {
            // Underflow would occur
            result = 0;
            success = false;
        }
    }
}
