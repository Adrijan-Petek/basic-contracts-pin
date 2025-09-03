// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/utils/Counters.sol";

import "hardhat/console.sol";

import "./Cafe.sol";
import "./Assert.sol";
import "./List.sol";
import "./ITest.sol";

using List for List.ARList;

interface IBasicContractTest {
    function adder(
        uint _a,
        uint _b
    ) external returns (uint result, bool success);

    function subtractor(
        uint _a,
        uint _b
    ) external returns (uint result, bool success);
}

library Caller {
    function callRemoteAdder(
        IBasicContractTest _submission,
        uint _a,
        uint _b
    ) internal returns (uint, bool, bool) {
        try _submission.adder(_a, _b) returns (uint result, bool success) {
            return (result, success, false);
        } catch {
            return (0, false, true);
        }
    }

    function callRemoteSubtractor(
        IBasicContractTest _submission,
        uint _a,
        uint _b
    ) internal returns (uint, bool, bool) {
        try _submission.subtractor(_a, _b) returns (uint result, bool success) {
            return (result, success, false);
        } catch {
            return (0, false, true);
        }
    }
}

contract test1Plus2 is ITest {
    function execute(
        address _submissionAddress
    ) external override returns (Cafe.TestResult memory) {
        IBasicContractTest submission = IBasicContractTest(_submissionAddress);
        
        // Create a dynamic array to hold our results
        List.AssertResult[] memory results = new List.AssertResult[](10); // Pre-allocate space
        uint256 resultCount = 0;
        
        (uint res, bool err, bool callError) = Caller.callRemoteAdder(
            submission,
            1,
            2
        );
        
        if (callError) {
            results[resultCount] = List.AssertResult(false, "Call to adder failed", "", "", "");
            resultCount++;
        } else {
            results[resultCount] = Assert.equal(res, 3);
            resultCount++;
            results[resultCount] = Assert.isFalse(err);
            resultCount++;
        }
        
        // Create the final result array with exact size
        List.AssertResult[] memory finalResults = new List.AssertResult[](resultCount);
        for (uint256 i = 0; i < resultCount; i++) {
            finalResults[i] = results[i];
        }
        
        return Cafe.TestResult({
            assertResults: List.ARList(finalResults, resultCount),
            message: "1 + 2 should equal 3 and NOT return an error",
            passed: false // Will be set by Cafe contract
        });
    }
}

contract test1PlusMaxInt is ITest {
    function execute(
        address _submissionAddress
    ) external override returns (Cafe.TestResult memory) {
        IBasicContractTest submission = IBasicContractTest(_submissionAddress);
        
        List.AssertResult[] memory results = new List.AssertResult[](10);
        uint256 resultCount = 0;
        
        (uint res, bool err, bool callError) = Caller.callRemoteAdder(
            submission,
            1,
            type(uint).max
        );
        
        if (callError) {
            results[resultCount] = List.AssertResult(false, "Call to adder failed", "", "", "");
            resultCount++;
        } else {
            results[resultCount] = Assert.equal(res, 0);
            resultCount++;
            results[resultCount] = Assert.isTrue(err);
            resultCount++;
        }
        
        List.AssertResult[] memory finalResults = new List.AssertResult[](resultCount);
        for (uint256 i = 0; i < resultCount; i++) {
            finalResults[i] = results[i];
        }
        
        return Cafe.TestResult({
            assertResults: List.ARList(finalResults, resultCount),
            message: "1 + MAX_INT should equal 0 and return an error",
            passed: false
        });
    }
}

contract test2Minus1 is ITest {
    function execute(
        address _submissionAddress
    ) external override returns (Cafe.TestResult memory) {
        IBasicContractTest submission = IBasicContractTest(_submissionAddress);
        
        List.AssertResult[] memory results = new List.AssertResult[](10);
        uint256 resultCount = 0;
        
        (uint res, bool err, bool callError) = Caller.callRemoteSubtractor(
            submission,
            2,
            1
        );
        
        if (callError) {
            results[resultCount] = List.AssertResult(
                false,
                "Call to subtractor failed",
                "",
                "",
                ""
            );
            resultCount++;
        } else {
            results[resultCount] = Assert.equal(res, 1);
            resultCount++;
            results[resultCount] = Assert.isFalse(err);
            resultCount++;
        }
        
        List.AssertResult[] memory finalResults = new List.AssertResult[](resultCount);
        for (uint256 i = 0; i < resultCount; i++) {
            finalResults[i] = results[i];
        }
        
        return Cafe.TestResult({
            assertResults: List.ARList(finalResults, resultCount),
            message: "2 - 1 should equal 1 and NOT return an error",
            passed: false
        });
    }
}

contract test1Minus2 is ITest {
    function execute(
        address _submissionAddress
    ) external override returns (Cafe.TestResult memory) {
        IBasicContractTest submission = IBasicContractTest(_submissionAddress);
        
        List.AssertResult[] memory results = new List.AssertResult[](10);
        uint256 resultCount = 0;
        
        (uint res, bool err, bool callError) = Caller.callRemoteSubtractor(
            submission,
            1,
            2
        );
        
        if (callError) {
            results[resultCount] = List.AssertResult(
                false,
                "Call to subtractor failed",
                "",
                "",
                ""
            );
            resultCount++;
        } else {
            results[resultCount] = Assert.equal(res, 0);
            resultCount++;
            results[resultCount] = Assert.isTrue(err);
            resultCount++;
        }
        
        List.AssertResult[] memory finalResults = new List.AssertResult[](resultCount);
        for (uint256 i = 0; i < resultCount; i++) {
            finalResults[i] = results[i];
        }
        
        return Cafe.TestResult({
            assertResults: List.ARList(finalResults, resultCount),
            message: "1 - 2 should equal 0 and return an error",
            passed: false
        });
    }
}

contract BasicMathUnitTest is Cafe {
    constructor() Cafe("Basic Contracts Pin", "SCDBC") {
        tests.push(new test1Plus2());
        tests.push(new test1PlusMaxInt());
        tests.push(new test2Minus1());
        tests.push(new test1Minus2());
    }
}
