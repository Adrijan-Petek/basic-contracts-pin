// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

library List {
    struct ARList {
        AssertResult[] items;
        uint256 length;
    }
    
    struct AssertResult {
        bool success;
        string message;
        string expected;
        string actual;
        string context;
    }
    
    function create(ARList storage self) internal {
        // Initialize the list (items array is already initialized)
        self.length = 0;
    }
    
    function push(ARList storage self, AssertResult memory item) internal {
        self.items.push(item);
        self.length++;
    }
    
    function get(ARList storage self, uint256 index) internal view returns (AssertResult memory) {
        require(index < self.length, "Index out of bounds");
        return self.items[index];
    }
}

// We need this for the using directive
using List for List.ARList;

