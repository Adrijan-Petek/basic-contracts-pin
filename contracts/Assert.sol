// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

import "./List.sol";

library Assert {
    // Remove the duplicate AssertResult struct - use List.AssertResult instead
    
    function equal(uint256 actual, uint256 expected) internal pure returns (List.AssertResult memory) {
        bool success = actual == expected;
        return List.AssertResult({
            success: success,
            message: success ? "Values are equal" : "Values are not equal",
            expected: uintToString(expected),
            actual: uintToString(actual),
            context: "equal"
        });
    }
    
    function isTrue(bool value) internal pure returns (List.AssertResult memory) {
        return List.AssertResult({
            success: value,
            message: value ? "Value is true" : "Expected true but got false",
            expected: "true",
            actual: value ? "true" : "false",
            context: "isTrue"
        });
    }
    
    function isFalse(bool value) internal pure returns (List.AssertResult memory) {
        bool success = !value;
        return List.AssertResult({
            success: success,
            message: success ? "Value is false" : "Expected false but got true",
            expected: "false",
            actual: value ? "true" : "false",
            context: "isFalse"
        });
    }
    
    // Helper function to convert uint to string
    function uintToString(uint256 v) internal pure returns (string memory) {
        if (v == 0) {
            return "0";
        }
        uint256 j = v;
        uint256 length;
        while (j != 0) {
            length++;
            j /= 10;
        }
        bytes memory bstr = new bytes(length);
        uint256 k = length;
        j = v;
        while (j != 0) {
            bstr[--k] = bytes1(uint8(48 + j % 10));
            j /= 10;
        }
        return string(bstr);
    }
}
