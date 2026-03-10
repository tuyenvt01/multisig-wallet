# Web3 Smart Contracts

This repository contains Solidity smart contracts and deployment scripts built with Hardhat.

## 📂 Project Structure

contracts/
  Staking.sol
  MultiSigWallet.sol

scripts/
  deploy.js

test/

hardhat.config.js

## ⚙️ Setup

Install dependencies

npm install

Compile contracts

npx hardhat compile

## 🚀 Deploy

Run local node

npx hardhat node

Deploy contract

npx hardhat run scripts/deploy.js --network localhost

Deploy to testnet

npx hardhat run scripts/deploy.js --network sepolia

## 🔐 Environment Variables

Create `.env` file

RPC_URL=your_rpc_url
PRIVATE_KEY=your_private_key

## 🛠 Tech Stack

Solidity  
Hardhat  
Ethers.js  

## 📜 License

MIT
