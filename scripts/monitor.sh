#!/bin/bash

# Solana Validator Monitoring Script

set -e

while true; do
    clear
    echo "=========================================="
    echo "     Solana Validator Monitor"
    echo "=========================================="
    echo ""
    
    # Check if validator is running
    if ! pgrep -x "solana-validator" > /dev/null; then
        echo "WARNING: Validator is not running!"
        echo ""
        sleep 5
        continue
    fi
    
    # Catchup status
    echo "Catchup Status:"
    solana catchup --our-localhost 2>/dev/null || echo "  Still syncing..."
    echo ""
    
    # Validator info
    echo "Validator Info:"
    IDENTITY=$(solana-keygen pubkey /home/solana/validator-keypair.json)
    echo "  Identity: ${IDENTITY}"
    
    BALANCE=$(solana balance ${IDENTITY} 2>/dev/null || echo "N/A")
    echo "  Balance: ${BALANCE}"
    echo ""
    
    # Slot progress
    echo "Slot Progress:"
    SLOT=$(solana slot 2>/dev/null || echo "N/A")
    echo "  Current slot: ${SLOT}"
    
    EPOCH=$(solana epoch-info 2>/dev/null | head -5)
    echo "${EPOCH}" | sed 's/^/  /'
    echo ""
    
    # Vote account status
    echo "Vote Account:"
    VOTE_PUBKEY=$(solana-keygen pubkey /home/solana/vote-account-keypair.json 2>/dev/null)
    if [ -n "${VOTE_PUBKEY}" ]; then
        solana vote-account ${VOTE_PUBKEY} 2>/dev/null | head -10 | sed 's/^/  /' || echo "  Vote account not found on-chain"
    fi
    echo ""
    
    # System resources
    echo "System Resources:"
    VALIDATOR_PID=$(pgrep -x solana-validator)
    if [ -n "$VALIDATOR_PID" ]; then
        ps -p $VALIDATOR_PID -o %cpu,%mem --no-headers | while read cpu mem; do
            echo "  CPU: ${cpu}%"
            echo "  Memory: ${mem}%"
        done
    fi
    
    # Disk usage
    echo ""
    echo "Storage:"
    df -h /mnt/ledger 2>/dev/null | tail -1 | awk '{print "  Ledger disk: " $3 " / " $2 " (" $5 " used)"}'
    df -h /mnt/accounts 2>/dev/null | tail -1 | awk '{print "  Accounts disk: " $3 " / " $2 " (" $5 " used)"}'
    
    echo ""
    echo "Last updated: $(date)"
    echo "Press Ctrl+C to exit"
    
    sleep 30
done
