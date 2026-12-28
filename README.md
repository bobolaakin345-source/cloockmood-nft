# CloockMood NFT

A fully on-chain SVG NFT (ERC721) built with Foundry. The owner or an approved address can call `flipMood` to switch between happy and sad.

Verified on Sepolia: https://sepolia.etherscan.io/address/0xD122092c2243eb045BC7bAc6678f37C797Ed7a4c#code

```bash
forge test
forge script script/DeployCloockMoodNft.s.sol --rpc-url $SEPOLIA_RPC_URL --account <keystore_name> --broadcast --verify
```
