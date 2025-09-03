// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "./List.sol";
import "./ITest.sol";

contract Cafe is ERC721 {
    using List for List.ARList;
    
    struct TestResult {
        List.ARList assertResults;
        string message;
        bool passed;
    }
    
    ITest[] public tests;
    uint256 private _tokenIdCounter;
    
    constructor(string memory name, string memory symbol) ERC721(name, symbol) {
        _tokenIdCounter = 1;
    }
    
    function runTests(address submissionAddress) external returns (TestResult[] memory) {
        TestResult[] memory results = new TestResult[](tests.length);
        uint256 passedTests = 0;
        
        for (uint256 i = 0; i < tests.length; i++) {
            results[i] = tests[i].execute(submissionAddress);
            
            // Check if all assertions in this test passed
            bool testPassed = true;
            // Access the items array directly instead of using get()
            for (uint256 j = 0; j < results[i].assertResults.items.length; j++) {
                if (!results[i].assertResults.items[j].success) {
                    testPassed = false;
                    break;
                }
            }
            results[i].passed = testPassed;
            
            if (testPassed) {
                passedTests++;
            }
        }
        
        // Mint NFT if all tests passed
        if (passedTests == tests.length) {
            _safeMint(msg.sender, _tokenIdCounter);
            _tokenIdCounter++;
        }
        
        return results;
    }
    
    function getTestCount() external view returns (uint256) {
        return tests.length;
    }
}


