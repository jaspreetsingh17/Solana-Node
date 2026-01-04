#!/bin/bash

# Solana Validator Start Script

set -e

IDENTITY="/home/solana/validator-keypair.json"
VOTE_ACCOUNT="/home/solana/vote-account-keypair.json"
LEDGER_DIR="/mnt/ledger"
ACCOUNTS_DIR="/mnt/accounts"
LOG_FILE="/home/solana/validator.log"

echo "Starting Solana Validator..."

# Check keys exist
if [ ! -f "${IDENTITY}" ]; then
    echo "ERROR: Identity keypair not found at ${IDENTITY}"
    exit 1
fi

if [ ! -f "${VOTE_ACCOUNT}" ]; then
    echo "ERROR: Vote account keypair not found at ${VOTE_ACCOUNT}"
    exit 1
fi

# Start system tuner
sudo systemctl start solana-sys-tuner

# Start validator
exec solana-validator \
    --identity ${IDENTITY} \
    --vote-account ${VOTE_ACCOUNT} \
    --ledger ${LEDGER_DIR} \
    --accounts ${ACCOUNTS_DIR} \
    --log ${LOG_FILE} \
    --entrypoint entrypoint.mainnet-beta.solana.com:8001 \
    --entrypoint entrypoint2.mainnet-beta.solana.com:8001 \
    --entrypoint entrypoint3.mainnet-beta.solana.com:8001 \
    --expected-genesis-hash 5eykt4UsFv8P8NJdTREpY1vzqKqZKvdpKuc147dw2N9d \
    --known-validator 7Np41oeYqPefeNQEHSv1UDhYrehxin3NStELsSKCT4K2 \
    --known-validator GdnSyH3YtwcxFvQrVVJMm1JhTS4QVX7MFsX56uJLUfiZ \
    --known-validator DE1bawNcRJB9rVm3buyMVfr8mBEoyyu73NBovf2oXJsJ \
    --known-validator CakcnaRDHka2gXyfbEd2d3xsvkJkqsLw2akB3zsN1D2S \
    --only-known-rpc \
    --rpc-port 8899 \
    --dynamic-port-range 8000-8020 \
    --wal-recovery-mode skip_any_corrupted_record \
    --limit-ledger-size 50000000 \
    --accounts-db-caching-enabled \
    --no-port-check \
    --private-rpc \
    --full-rpc-api \
    --enable-rpc-transaction-history \
    --maximum-local-snapshot-age 500 \
    --maximum-full-snapshots-to-retain 2 \
    --maximum-incremental-snapshots-to-retain 4
