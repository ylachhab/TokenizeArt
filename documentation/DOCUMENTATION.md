# Technical Documentation — Lachhab42Art NFT

## Table of Contents

1. [Project Summary](#1-project-summary)
2. [Smart Contract Architecture](#2-smart-contract-architecture)
3. [NFT Metadata & Image](#3-nft-metadata--image)
4. [Deployment Workflow](#4-deployment-workflow)
5. [Minting Workflow](#5-minting-workflow)
6. [Security & Ownership](#6-security--ownership)
7. [Marketplace Integration (Rarible)](#7-marketplace-integration-rarible)
8. [Function Reference](#8-function-reference)
9. [Glossary](#9-glossary)

---

## 1. Project Summary

**Lachhab42Art** is an ERC-721 Non-Fungible Token deployed on the Ethereum Sepolia Testnet. It was built for the 42 School TokenizeArt project with the goal of learning Web3 smart contract development, IPFS storage, and NFT marketplace integration.

| Property   | Value                                       |
| ---------- | ------------------------------------------- |
| Artist     | ylachhab                                    |
| Token Name | Lachhab 42 Art                             |
| Symbol     | LA42                                        |
| Standard   | ERC-721                                     |
| Network    | Ethereum Sepolia Testnet                    |
| Compiler   | Solidity 0.8.20                             |
| Libraries  | OpenZeppelin v5 (ERC721URIStorage, Ownable) |

---

## 2. Smart Contract Architecture

### File: `code/Lachhab42Art.sol`

The contract inherits from two OpenZeppelin contracts:

### `ERC721URIStorage`

Extends the base ERC-721 standard with per-token URI storage. This enables each token to have its own unique IPFS metadata link stored on-chain via `_setTokenURI()`.

### `Ownable`

Restricts sensitive functions to the contract owner (the deployer). The `onlyOwner` modifier on `mintNFT` ensures only the authorized address can create new tokens.

### Constructor

```solidity
constructor()
    ERC721("Lachhab 42 Art", "LA42")
    Ownable(msg.sender)
{}
```

- Sets the collection name to `"Lachhab 42 Art"`
- Sets the token symbol to `"LA42"`
- Assigns contract ownership to the deploying wallet

### `mintNFT` Function

```solidity
function mintNFT(address recipient, uint256 tokenId, string memory uri)
    public
    onlyOwner
```

Parameters:

- `recipient` — wallet address that receives the NFT
- `tokenId` — unique integer ID for the token (e.g., `1`)
- `uri` — IPFS metadata URI string

Internally calls:

- `_safeMint(recipient, tokenId)` — mints token safely, reverts if tokenId exists
- `_setTokenURI(tokenId, uri)` — stores metadata URI on-chain

---

## 3. NFT Metadata & Image

### metadata.json

```json
{
  "name": "42 TokenizeArt starry night",
  "description": "NFT created for the TokenizeArt 42 project",
  "image": "ipfs://bafybeifrerfsu26jolqsonl47idspcr5v73jnnxy2zfyqqaon7cmonhrbu",
  "attributes": [
    { "trait_type": "artist", "value": "ylachhab" }
  ]
}
```

This metadata follows the **OpenSea/ERC-721 metadata standard**, which is recognised by all major marketplaces including Rarible.

### IPFS Storage

The image and metadata are stored on IPFS — a decentralized, peer-to-peer file system. Content is addressed by its cryptographic hash (CID), making it immutable and tamper-proof. The `ipfs://` URI prefix allows wallets and marketplaces to resolve the content via any IPFS gateway (e.g., `https://ipfs.io/ipfs/<CID>`).

---

## 4. Deployment Workflow

### Tools Required

- Browser with MetaMask extension
- Remix IDE (https://remix.ethereum.org)
- Sepolia testnet ETH (free at https://cloud.google.com/application/web3/faucet/ethereum/sepolia)

### Steps

1. Create `Lachhab42Art.sol` in Remix and paste the contract code
2. Compile with Solidity `0.8.20`
3. Switch MetaMask to **Sepolia Testnet** (Chain ID: 11155111)
4. In Remix → Deploy tab → Environment: **Injected Provider - MetaMask**
5. Click **Deploy** → confirm transaction in MetaMask
6. Copy the deployed contract address from Remix

---

## 5. Minting Workflow

Once the contract is deployed:

1. In Remix → **Deploy & Run** → paste contract address in **At Address**
2. Expand `mintNFT` function
3. Enter:
   - `recipient`: your wallet address
   - `tokenId`: `1`
   - `uri`: `ipfs://bafybeifrerfsu26jolqsonl47idspcr5v73jnnxy2zfyqqaon7cmonhrbu`
4. Click **transact** → confirm in MetaMask
5. Verify ownership by calling `ownerOf(1)` — should return your address

---

## 6. Security & Ownership

### Ownership Model

The contract uses OpenZeppelin's `Ownable` pattern:

- The deployer becomes the **owner** automatically
- Only the owner can call `mintNFT` (protected by `onlyOwner` modifier)
- Ownership can be transferred via `transferOwnership(newAddress)` if needed

### Safe Minting

`_safeMint` is used instead of `_mint` to:

- Check that the recipient address can handle ERC-721 tokens
- Prevent tokens from being locked in non-compatible contracts
- Revert the transaction if the tokenId already exists

---

## 7. Marketplace Integration (Rarible)

### Viewing on Rarible

1. Go to https://testnet.rarible.com/ (or testnet equivalent)
2. Connect MetaMask wallet
3. Navigate to **My Items** → your NFT should appear
4. If not indexed yet, use **Import NFT** → enter contract address + token ID

### Why Rarible?

Rarible supports Ethereum Sepolia testnet and automatically reads on-chain `tokenURI` data to display NFT image and metadata — making it a perfect demonstration tool for this project.

---

## 8. Function Reference

| Function                            | Visibility | Modifier  | Description                  |
| ----------------------------------- | ---------- | --------- | ---------------------------- |
| `mintNFT(address, uint256, string)` | public     | onlyOwner | Mints a new NFT to recipient |
| `ownerOf(uint256)`                  | public     | —         | Returns the owner of a token |
| `tokenURI(uint256)`                 | public     | —         | Returns IPFS metadata URI    |
| `transferOwnership(address)`        | public     | onlyOwner | Transfers contract ownership |
| `name()`                            | public     | —         | Returns "Lachhab 42 Art"    |
| `symbol()`                          | public     | —         | Returns "LA42"               |
