# TokenizeArt

A 42 Network Solidity project that represents a digital artwork as an
ERC-721 token on the Ethereum Sepolia test network. The project covers
the contract, the artwork, the token metadata, and the minting workflow.

## How it fits together

[The Solidity contract](code/Lachhab42Art.sol) defines token behavior
using OpenZeppelin. The [metadata](mint/metadata.json) describes the
artwork, while IPFS stores content referred to by the token URI. The
contract restricts minting to its owner.

## Reproduce on a test network

Read the [deployment guide](deployment/DEPLOYMENT_GUIDE.md). Open
[`code/Lachhab42Art.sol`](code/Lachhab42Art.sol) in Remix with a matching
Solidity compiler, and use a dedicated test wallet and Sepolia test funds.
Follow the [minting guide](mint/MINT.md) to prepare the metadata URI.
After minting, inspect the resulting token using the returned token ID
and confirm its owner and metadata URI.

The [technical documentation](documentation/DOCUMENTATION.md)
explains the contract and deployment choices. The
[images directory](images) holds the artwork.
