// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title Lachhab42Art
 * @dev ERC-721 NFT contract for the TokenizeArt project
 * @notice Allows the owner to mint NFTs with custom metadata
 * Network: Ethereum Sepolia Testnet
 */
contract Lachhab42Art is ERC721URIStorage, Ownable {

    /**
     * @dev Constructor sets the token name, symbol, and assigns
     *      contract ownership to the deployer (msg.sender).
     *      Inherits ERC721 and Ownable from OpenZeppelin.
     */
    constructor()
        ERC721("Lachhab 42 Art", "LA42")
        Ownable(msg.sender)
    {}

    /**
     * @notice Mint a new NFT with a given tokenId and metadata URI
     * @param recipient The address that will receive the minted NFT
     * @param tokenId The unique ID for the new token
     * @param uri The IPFS metadata URI (e.g. ipfs://...)
     */
    function mintNFT(address recipient,uint256 tokenId, string memory uri)
        public
        onlyOwner
    {

        // Safely mint the token to recipient; reverts if tokenId already exists
        _safeMint(recipient, tokenId);

        // Attach the IPFS metadata URI to this token   
        _setTokenURI(tokenId, uri);
    }

}