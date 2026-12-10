# MiniToken (`MINI`) — ERC-20 Token Project (Foundry)

A minimal, ready-to-use project to create, test, and deploy an **ERC-20** fungible token in **Solidity** (`^0.8.24`) using **OpenZeppelin** contracts and **Foundry**.

## Features

* **ERC-20 Standard** (`ERC20`): transfers, allowances (`approve`, `transferFrom`), balances (`balanceOf`), and 18 decimals by default.
* **Initial Supply**: mints an initial supply (defaulting to `1_000_000` whole tokens, or `1_000_000 * 10**18` base units) assigned to the initial owner upon deployment.
* **Controlled Minting** (`Ownable`): `mint(address to, uint256 amount)` function restricted strictly to the contract owner.
* **Token Burning** (`ERC20Burnable`): allows any token holder to burn their own tokens (`burn`) or approved tokens (`burnFrom`).

## Project Structure

```text
mini-token-erc20/
├── README.md
├── foundry.toml
├── script/
│   └── DeployMiniToken.s.sol
├── src/
│   └── MiniToken.sol
└── test/
    └── MiniToken.t.sol
```

## Prerequisites

* [Foundry](https://book.getfoundry.sh/getting-started/installation) (`forge` and `anvil` installed)
* OpenZeppelin Contracts dependency (`@openzeppelin/contracts`)

## Installation

If you extract this archive into a new folder, install the OpenZeppelin Contracts library:

```bash
forge install OpenZeppelin/openzeppelin-contracts --no-commit
```

Make sure `foundry.toml` includes the proper remapping:

```toml
[profile.default]
src = "src"
out = "out"
libs = ["lib"]
remappings = ["@openzeppelin/contracts/=lib/openzeppelin-contracts/contracts/"]
```

## Running Tests

```bash
forge test -vv
```

## Local Deployment (Anvil)

1. Start a local Ethereum node in one terminal:

```bash
anvil
```

2. Deploy the contract from a second terminal (using one of the default test private keys displayed by Anvil):

```bash
PRIVATE_KEY=0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
forge script script/DeployMiniToken.s.sol:DeployMiniToken \
  --rpc-url http://127.0.0.1:8545 \
  --broadcast
```

## Security Notice

* Never expose a real private key in plain text inside a shell command, an untracked `.env` file, or a Git repository.
* Always test your smart contracts thoroughly on a local network or testnet (such as Sepolia) and conduct an audit before deploying to mainnet with real funds.
