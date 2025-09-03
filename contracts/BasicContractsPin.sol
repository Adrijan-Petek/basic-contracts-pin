// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @title Basic Contracts Pin NFT (Soulbound)
contract BasicContractsPin is ERC721, Ownable {

    uint256 public tokenCounter;

    constructor() ERC721("Basic Contracts Pin", "BCPIN") Ownable(msg.sender) {
        tokenCounter = 1;
    }

    /// @notice Mint a new NFT to the given address
    function mint(address recipient) external onlyOwner {
        _safeMint(recipient, tokenCounter);
        tokenCounter++;
    }

    // Do NOT override transferFrom / safeTransferFrom / approve / setApprovalForAll
    // This ensures compatibility with your OpenZeppelin version
    // Users will only ever be able to receive NFTs via minting
}
