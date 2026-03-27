# Mint Guide — Lachhab42Art NFT

## Prerequisites
- Contract already deployed on Sepolia (see `../deployment/DEPLOY.md`)
- MetaMask connected as the **contract owner** account
- Metadata JSON uploaded to IPFS (see metadata URI below)

## Metadata URI (IPFS)
```
ipfs://bafybeifrerfsu26jolqsonl47idspcr5v73jnnxy2zfyqqaon7cmonhrbu
```
Upload `metadata.json` to Pinata (https://pinata.cloud) or NFT.Storage to get your own CID.

## Minting via Remix

1. Open Remix → **Deploy & Run Transactions** tab
2. Load your deployed contract by pasting its address into **At Address**
3. Expand the `mintNFT` function
4. Fill in the parameters:
   - `recipient` : your wallet address (e.g. `0xYourWalletAddress`)
   - `tokenId`   : `1` (or any unique integer)
   - `uri`       : `ipfs://bafybeifrerfsu26jolqsonl47idspcr5v73jnnxy2zfyqqaon7cmonhrbu`
5. Click **transact** and confirm in MetaMask

## Verifying Ownership

After minting, call `ownerOf` to confirm ownership:
- In Remix, expand the `ownerOf` function
- Enter `tokenId`: `1`
- Click **call** — it should return your wallet address

## Viewing on Rarible
1. Go to https://testnet.rarible.com (or main Rarible for mainnet)
2. Connect your MetaMask wallet
3. Your NFT should appear under **My Items**
4. If not visible, use **Import** and paste your contract address + token ID

## Checking tokenURI
Call `tokenURI(1)` in Remix — it should return:
```
ipfs://bafybeifrerfsu26jolqsonl47idspcr5v73jnnxy2zfyqqaon7cmonhrbu
```

## Security Notes
- Only the contract **owner** (deployer address) can call `mintNFT`
- The `onlyOwner` modifier protects this function from unauthorized minting
- `_safeMint` ensures the recipient can safely receive ERC-721 tokens
