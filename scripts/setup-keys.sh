#!/bin/bash

# Solana Key Generation Script
# Run this after installation to create necessary keypairs

set -e

KEY_DIR="/home/solana"
BACKUP_DIR="/backup/solana-keys"

echo "Solana Key Setup"
echo "================"
echo ""
echo "WARNING: Store these keys securely! Loss of keys means loss of funds."
echo ""

# Create backup directory
mkdir -p ${BACKUP_DIR}
chmod 700 ${BACKUP_DIR}

# Switch to solana user
cd ${KEY_DIR}

# Generate validator identity keypair
if [ ! -f "${KEY_DIR}/validator-keypair.json" ]; then
    echo "Generating validator identity keypair..."
    solana-keygen new --no-bip39-passphrase -o ${KEY_DIR}/validator-keypair.json
    cp ${KEY_DIR}/validator-keypair.json ${BACKUP_DIR}/
    echo "Validator identity created"
else
    echo "Validator identity already exists"
fi

# Generate vote account keypair
if [ ! -f "${KEY_DIR}/vote-account-keypair.json" ]; then
    echo "Generating vote account keypair..."
    solana-keygen new --no-bip39-passphrase -o ${KEY_DIR}/vote-account-keypair.json
    cp ${KEY_DIR}/vote-account-keypair.json ${BACKUP_DIR}/
    echo "Vote account keypair created"
else
    echo "Vote account keypair already exists"
fi

# Generate authorized withdrawer keypair
if [ ! -f "${KEY_DIR}/withdrawer-keypair.json" ]; then
    echo "Generating authorized withdrawer keypair..."
    solana-keygen new --no-bip39-passphrase -o ${KEY_DIR}/withdrawer-keypair.json
    cp ${KEY_DIR}/withdrawer-keypair.json ${BACKUP_DIR}/
    echo "Withdrawer keypair created"
else
    echo "Withdrawer keypair already exists"
fi

# Set permissions
chmod 600 ${KEY_DIR}/*.json
chown solana:solana ${KEY_DIR}/*.json

# Display public keys
echo ""
echo "Public Keys:"
echo "============"
echo ""
echo "Validator Identity:"
solana-keygen pubkey ${KEY_DIR}/validator-keypair.json
echo ""
echo "Vote Account:"
solana-keygen pubkey ${KEY_DIR}/vote-account-keypair.json
echo ""
echo "Withdrawer:"
solana-keygen pubkey ${KEY_DIR}/withdrawer-keypair.json

echo ""
echo "Keys backed up to: ${BACKUP_DIR}"
echo ""
echo "IMPORTANT: Copy backup directory to secure offline storage immediately!"
echo ""
echo "Next steps:"
echo "1. Send SOL to validator identity address for transaction fees"
echo "2. Create vote account on-chain:"
echo "   solana create-vote-account vote-account-keypair.json validator-keypair.json withdrawer-keypair.json"
