# Solana Validator Node Deployment

Complete guide for setting up a Solana validator or RPC node.

## Overview

Solana is a high-performance blockchain requiring significant hardware resources. This repository contains configuration and scripts for deploying a Solana node, either as a validator participating in consensus or as an RPC node for querying the network.

## Hardware Requirements

### Validator Node
- CPU: 12+ cores / 24+ threads at 2.8GHz or faster
- RAM: 256GB or more
- Storage: 2TB NVMe SSD (PCIe Gen3 x4 or better)
- GPU: Not required but CUDA-enabled GPU can help
- Network: 1 Gbps symmetric, unmetered

### RPC Node
- CPU: 16+ cores
- RAM: 512GB recommended
- Storage: 2TB+ NVMe for ledger, additional for accounts index
- Network: 1 Gbps symmetric

## Quick Start

```bash
git clone https://github.com/your-username/solana-validator-node.git
cd solana-validator-node
chmod +x scripts/install.sh
./scripts/install.sh
```

## Directory Structure

```
.
├── config/
│   ├── validator.yml
│   └── solana-sys-tuner.service
├── scripts/
│   ├── install.sh
│   ├── start-validator.sh
│   ├── setup-keys.sh
│   └── monitor.sh
├── docs/
│   ├── staking.md
│   └── troubleshooting.md
└── systemd/
    └── solana-validator.service
```

## Node Types

### Validator
- Participates in consensus
- Requires staking SOL
- Earns rewards for validation
- Needs vote account setup

### RPC Node
- Provides API access
- Does not participate in consensus
- No staking required
- Good for dApp backends

## Ports

| Port | Purpose |
|------|---------|
| 8000-8020 | UDP - TPU, Gossip, Repair |
| 8899 | HTTP JSON RPC |
| 8900 | WebSocket RPC |

## Important Notes

- Solana requires precise system tuning
- Network bandwidth is critical
- Storage I/O performance directly impacts node performance
- Keep your validator software updated

## License

MIT License
