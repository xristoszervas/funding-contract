# Funding Smart Contract 💰

This Solidity project allows users to fund a contract with ETH, ensuring the value sent is above a USD minimum using Chainlink price feeds.

## 🛠 Files
- Funding.sol
- PriceConverter.sol

## 🔒 Security
- Owner-only withdrawals.
- Tracks individual funding.
- Accepts ETH only above a USD minimum (5 USD).

## 📦 Requirements
- Solidity ^0.8.0
- Chainlink Data Feeds
- Deployed on Sepolia testnet (or similar)

## 🔧 Usage
1. Deploy Funding.sol
2. Fund with ETH (if it meets the minimum)
3. Only the owner can call withdraw() to transfer all funds

---
Powered by Chainlink oracles for accurate ETH/USD conversion.

