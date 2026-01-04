# Solana Validator Troubleshooting

## Common Issues

### Validator Not Catching Up

**Symptom**: Validator stays behind the network tip

**Solutions**:
1. Check network bandwidth - Solana requires consistent high bandwidth
2. Verify storage I/O performance
3. Ensure system tuning is applied
4. Check CPU utilization - may need faster CPU

```bash
solana catchup --our-localhost
solana gossip | head -20
```

### Snapshot Download Failing

**Symptom**: Validator cannot download snapshots from cluster

**Solutions**:
1. Try different known validators as snapshot source
2. Check disk space
3. Verify network connectivity to snapshot providers
4. Download snapshot manually and place in ledger directory

### Vote Transactions Failing

**Symptom**: Vote account not registering votes

**Solutions**:
1. Ensure validator identity has SOL for fees
2. Check vote account is properly created
3. Verify authorized voter is set correctly

```bash
solana vote-account <VOTE_PUBKEY>
solana balance <IDENTITY_PUBKEY>
```

### High Memory Usage

**Symptom**: Validator consuming too much RAM

**Solutions**:
1. Reduce accounts index memory limit
2. Enable accounts db caching
3. Limit ledger size more aggressively

### Database Corruption

**Symptom**: Validator fails with RocksDB errors

**Solutions**:
1. Stop validator
2. Clear ledger directory
3. Restart and let it download fresh snapshot

```bash
sudo systemctl stop solana-validator
rm -rf /mnt/ledger/*
rm -rf /mnt/accounts/*
sudo systemctl start solana-validator
```

## Performance Tuning

### CPU Performance Mode

```bash
sudo cpupower frequency-set --governor performance
```

### Check System Tuning

```bash
sysctl net.core.rmem_max
sysctl vm.max_map_count
cat /proc/sys/fs/nr_open
```

## Useful Commands

```bash
# Check validator status
solana-validator --ledger /mnt/ledger monitor

# View logs
tail -f /home/solana/validator.log

# Check vote credits
solana vote-account <VOTE_PUBKEY> --with-credits

# Check cluster nodes
solana gossip

# Delinquent validators
solana validators --delinquent

# Stake distribution
solana stakes <VOTE_PUBKEY>
```

## Logs Location

- Main log: /home/solana/validator.log
- Systemd: journalctl -u solana-validator -f
