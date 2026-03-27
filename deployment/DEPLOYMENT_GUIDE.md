# Deployment Guide for TokenizeArt on Sepolia

## Prerequisites

Before deploying, ensure you have:

1. **MetaMask Wallet** installed (https://metamask.io)
2. **Sepolia Test ETH** in your wallet
3. **Remix IDE** access (https://remix.ethereum.org)

---

## Step 1: Get Sepolia Test ETH

You need Sepolia ETH to pay for gas fees. Get free test ETH from these faucets:

- **PoW Sepolia Faucet**: https://sepolia-faucet.pk910.de/
- **Google Cloud Faucet**: https://cloud.google.com/application/web3/faucet/ethereum/sepolia

---

## Step 2: Configure MetaMask for Sepolia

1. Open MetaMask
2. Click the network dropdown (top center)
3. Enable "Show test networks" in Settings if not visible
4. Select "Sepolia test network"
5. Verify your Sepolia ETH balance appears

**Manual Network Configuration (if needed):**

- Network Name: Sepolia
- RPC URL: https://sepolia.infura.io/v3/YOUR_INFURA_KEY or https://rpc.sepolia.org
- Chain ID: 11155111
- Currency Symbol: SepoliaETH
- Block Explorer: https://sepolia.etherscan.io

---

## Step 3: Open and Configure Remix

1. Go to https://remix.ethereum.org
2. Create new file: `TokenizeArt.sol`
3. Copy your contract code from `code/TokenizeArt.sol`
4. Paste it into Remix

---

## Step 4: Compile the Contract

1. Click **"Solidity Compiler"** icon (left sidebar)
2. Select compiler: **0.8.20** or higher
3. Click **"Compile TokenizeArt.sol"**
4. Wait for green checkmark ✓

## Step 5: Deploy

1. Click **"Deploy & Run Transactions"** icon (left sidebar)
2. Change **Environment** to: **"Injected Provider - MetaMask"**
3. MetaMask pops up → Click **"Connect"**
4. Click orange **"Deploy"** button
5. MetaMask pops up again → Click **"Confirm"**
6. Wait ~30 seconds for confirmation

## Step 6: Test It Works

In Remix, under "Deployed Contracts", click these buttons:

- `name()` → Should show "Lachhab 42 Art" ✓
- `symbol()` → Should show "LA42" ✓
- `owner()` → Should show your wallet address ✓
- `totalSupply()` → Should show 0 ✓

**✅ Done! Your contract is deployed!**

# 📝 Your Deployment Record

**Fill this out after deploying:**

```
Contract Address:     i

Your Wallet Address:  0x5f6d627dc8e71745d582c6436c5de39bf961ecc9

Etherscan Link:       https://sepolia.etherscan.io/address/0x5f6d627dc8e71745d582c6436c5de39bf961ecc9
```

## 🎯 Next: Mint Your NFT

See `mint/MINT_INFO.md` for minting instructions!
