# ZK Identity Voting System

In the 2026 landscape of decentralized governance, privacy is a critical requirement. This repository implements a professional-grade voting system where participants can verify their eligibility and cast votes without revealing their identity on-chain.

## Features
- **Privacy-Preserving:** Uses zk-SNARKs to prove "membership" in a set of eligible voters without revealing which member is voting.
- **Double-Vote Prevention:** Integrated nullifier logic to ensure each eligible identity can only vote once.
- **Gas Optimized:** Implemented in Circom and Solidity for efficient verification on EVM chains.
- **Flat Architecture:** All circuits, contracts, and deployment scripts are organized in the root directory for maximum transparency.

## How it Works
1. **Circuit Generation:** The `voting.circom` file defines the zero-knowledge logic.
2. **Proof Generation:** Voters generate a proof locally using their private credentials.
3. **Verification:** The `VotingVerifier.sol` contract verifies the proof and records the vote anonymously.

## Tech Stack
- Solidity ^0.8.20
- Circom (Zero-Knowledge Circuits)
- SnarkJS
- Hardhat
