# ICRC Token Integration Guide

## Overview

This document explains how the Unruggable Token Creator integrates with the [Pan-Industrial ICRC fungible token](https://github.com/PanIndustrial-Org/ICRC_fungible) implementation to create new token instances.

## Architecture

### Token Factory Pattern

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│                 │     │                 │     │                 │
│  Token Factory  │────▶│  ICRC WASM     │────▶│  New Token      │
│    Canister     │     │   Template      │     │   Instance      │
│                 │     │                 │     │                 │
└─────────────────┘     └─────────────────┘     └─────────────────┘
        │                                               │
        │                                               │
        └──────────────── Deploys ─────────────────────┘
```

### Process Flow

1. **User Request**: User provides token configuration through the frontend
2. **Validation**: Factory validates configuration and payment
3. **Deployment**: Factory deploys new canister with ICRC WASM
4. **Initialization**: New canister is initialized with user parameters
5. **Control Transfer**: Canister control is transferred to SneedDAO
6. **Liquidity Lock**: If configured, liquidity is locked via SneedLock

## ICRC Token Standards

The Pan-Industrial implementation supports:

- **ICRC-1**: Basic fungible token standard (transfer, balance, metadata)
- **ICRC-2**: Approval mechanism (approve, transferFrom)
- **ICRC-3**: Transaction log and archive
- **ICRC-4**: Batch transfers (optional)

## Initialization Parameters

When deploying a new token, the factory maps user configuration to ICRC initialization arguments:

```motoko
// User provides simple configuration
{
    name: "My Token",
    symbol: "MTK",
    decimals: 8,
    totalSupply: 1_000_000_00000000,
    fee: 10000
}

// Factory converts to ICRC initialization
{
    icrc1: {
        name: "My Token",
        symbol: "MTK",
        decimals: 8,
        fee: #Fixed(10000),
        minting_account: { owner = factory_principal; subaccount = null },
        initial_balances: [(user_account, total_supply)],
        // ... other parameters
    },
    icrc2: { /* approval settings */ },
    icrc3: { /* archive settings */ },
    icrc4: ?null  // Optional batch transfers
}
```

## Anti-Rug Mechanisms

### 1. Immediate Control Transfer
After deployment, the factory immediately transfers control to SneedDAO:
```motoko
await IC.update_settings({
    canister_id = new_token_canister;
    settings = {
        controllers = ?[sneed_dao_canister];
        // ... other settings
    }
});
```

### 2. Liquidity Locking
If initial liquidity is provided, it's automatically locked via SneedLock.

### 3. Team Token Vesting
Team allocations are sent to SneedLock with time-release schedules.

## Building the ICRC WASM

To update the ICRC token WASM template:

```bash
# Run the build script
./scripts/build-icrc-wasm.sh

# This will:
# 1. Clone the Pan-Industrial ICRC repository
# 2. Install dependencies via mops
# 3. Build the production WASM
# 4. Copy to src/unruggable_backend/wasm/icrc_ledger.wasm
```

## Testing

### Local Testing
1. Deploy the factory canister locally
2. Create a test token with minimal configuration
3. Verify all ICRC methods work correctly
4. Check control transfer to SneedDAO

### Testnet Testing
1. Deploy to IC testnet
2. Create tokens with various configurations
3. Test integration with ICPSwap
4. Verify indexer picks up new tokens

## Security Considerations

1. **WASM Integrity**: The ICRC WASM should be audited and version-locked
2. **Cycle Management**: Ensure sufficient cycles for token deployment
3. **Access Control**: Only authenticated users can create tokens
4. **Payment Verification**: Verify ckUSDC payment before deployment

## Troubleshooting

### Common Issues

1. **Insufficient Cycles**: Ensure factory has enough cycles for deployment
2. **Invalid Configuration**: Validate all parameters before deployment
3. **Control Transfer Failed**: Check SneedDAO canister is running

### Debug Commands

```bash
# Check factory canister status
dfx canister status token_factory

# View factory logs
dfx canister logs token_factory

# Query created tokens
dfx canister call token_factory get_all_tokens
```
