# tbcoin

A Clarinet-based Clarity smart contract project implementing a simple fungible token (`tbcoin`) on the Stacks blockchain.

## Overview

`tbcoin` is a simple fungible token with:

- Minting (restricted to the contract owner)
- Burning (by token holders, burning their own balance)
- Direct transfers between principals
- Read-only views for name, symbol, decimals, total supply, and balances

## Project structure

- `Clarinet.toml` – Clarinet project configuration and contract registration
- `contracts/tbcoin.clar` – Clarity smart contract implementing the tbcoin token
- `settings/Devnet.toml` – Local devnet configuration and accounts
- `settings/Testnet.toml` – Example testnet deployment configuration (fill in your mnemonic)
- `settings/Mainnet.toml` – Example mainnet deployment configuration (fill in your mnemonic)

## Prerequisites

- [Stacks Clarinet](https://github.com/hirosystems/clarinet) installed and available on your `PATH`.
  - Verify with:

    ```bash path=null start=null
    clarinet --version
    ```

- A recent version of `node` and `npm`/`pnpm`/`yarn` if you plan to use the generated TypeScript test tooling.

## Getting started

Clone this repository and enter the project directory:

```bash path=null start=null
cd /home/anthony/Documents/GitHub/tbcoin
```

Run a syntax check of the contract:

```bash path=null start=null
clarinet check
```

You should see Clarinet report that the contracts load successfully once everything is wired up.

## Contract interface

### Read-only functions

- `get-name () -> (string-ascii 32)` – Returns the token name (`"tbcoin"`).
- `get-symbol () -> (string-ascii 8)` – Returns the token symbol (`"TBC"`).
- `get-decimals () -> uint` – Returns the number of decimals (currently `u6`).
- `get-total-supply () -> uint` – Returns the total minted supply.
- `get-balance-of (owner principal) -> uint` – Returns `owner`'s balance.

### Public functions

- `mint (recipient principal) (amount uint) -> (response bool uint)`
  - Mints `amount` of `tbcoin` to `recipient`.
  - Only the contract owner is allowed to call this function.
- `burn (amount uint) -> (response bool uint)`
  - Burns `amount` of `tbcoin` from the caller's balance.
- `transfer (recipient principal) (amount uint) -> (response bool uint)`
  - Transfers `amount` of `tbcoin` from the caller to `recipient`.

### Error codes

- `ERR-NOT-AUTHORIZED` – `u100` – Caller is not allowed to perform the requested action.
- `ERR-INSUFFICIENT-BALANCE` – `u101` – Not enough balance to complete the operation.

## Development workflow

### Check contracts

Run static analysis and syntax checks on all registered contracts:

```bash path=null start=null
clarinet check
```

### REPL / console

Start an interactive console with the tbcoin contract loaded:

```bash path=null start=null
clarinet console
```

From the console, you can invoke read-only functions and simulate calls, e.g.:

```clarity path=null start=null
(contract-call? .tbcoin get-name)
```

### Devnet

To spin up a local devnet with the configuration in `settings/Devnet.toml`:

```bash path=null start=null
clarinet devnet start
```

This runs a local Stacks node and associated services suitable for development and testing.

## Testnet / Mainnet

The `settings/Testnet.toml` and `settings/Mainnet.toml` files contain example configurations.

- Replace the `mnemonic` values with your own **private** mnemonics before deploying.
- Never commit real mainnet mnemonics or private keys to version control.

## License

This project is licensed under the MIT License. See `LICENSE` for details.
