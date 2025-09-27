#!/bin/bash

# Script to build the Pan-Industrial ICRC token WASM for use as template

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$SCRIPT_DIR/.."
TEMP_DIR="/tmp/icrc_build_$$"

echo "Building Pan-Industrial ICRC token WASM..."

# Create temporary directory
mkdir -p "$TEMP_DIR"
cd "$TEMP_DIR"

# Clone the repository if not already cloned
if [ ! -d "ICRC_fungible" ]; then
    echo "Cloning Pan-Industrial ICRC repository..."
    git clone https://github.com/PanIndustrial-Org/ICRC_fungible.git
fi

cd ICRC_fungible

# Install mops if not available
if ! command -v mops &> /dev/null; then
    echo "Installing mops..."
    npm install -g ic-mops
fi

# Install dependencies
echo "Installing dependencies..."
mops install

# Build the token canister
echo "Building token canister..."
dfx build --check prodtoken

# Copy the WASM to our project
WASM_FILE=".dfx/local/canisters/prodtoken/prodtoken.wasm"
if [ -f "$WASM_FILE" ]; then
    echo "Copying WASM to project..."
    mkdir -p "$PROJECT_ROOT/src/unruggable_backend/wasm"
    cp "$WASM_FILE" "$PROJECT_ROOT/src/unruggable_backend/wasm/icrc_ledger.wasm"
    echo "WASM file copied successfully to src/unruggable_backend/wasm/icrc_ledger.wasm"
else
    echo "Error: WASM file not found at $WASM_FILE"
    exit 1
fi

# Cleanup
cd "$PROJECT_ROOT"
rm -rf "$TEMP_DIR"

echo "ICRC token WASM build complete!"
