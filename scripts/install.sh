#!/bin/bash

# Solana Validator Installation Script
# Tested on Ubuntu 22.04 LTS

set -e

SOLANA_VERSION="1.18.4"
SOLANA_USER="solana"
LEDGER_DIR="/mnt/ledger"
ACCOUNTS_DIR="/mnt/accounts"

echo "Installing Solana ${SOLANA_VERSION}..."

# System updates
sudo apt update && sudo apt upgrade -y

# Install dependencies
sudo apt install -y \
    curl \
    libssl-dev \
    libudev-dev \
    pkg-config \
    zlib1g-dev \
    llvm \
    clang \
    cmake \
    make \
    libprotobuf-dev \
    protobuf-compiler

# Create solana user
if ! id "${SOLANA_USER}" &>/dev/null; then
    sudo useradd -r -m -s /bin/bash ${SOLANA_USER}
fi

# Install Solana CLI
sh -c "$(curl -sSfL https://release.solana.com/v${SOLANA_VERSION}/install)"

# Add to PATH
export PATH="/home/${USER}/.local/share/solana/install/active_release/bin:$PATH"
echo 'export PATH="/home/'${USER}'/.local/share/solana/install/active_release/bin:$PATH"' >> ~/.bashrc

# Create directories
sudo mkdir -p ${LEDGER_DIR}
sudo mkdir -p ${ACCOUNTS_DIR}
sudo chown -R ${SOLANA_USER}:${SOLANA_USER} ${LEDGER_DIR}
sudo chown -R ${SOLANA_USER}:${SOLANA_USER} ${ACCOUNTS_DIR}
sudo chown -R ${SOLANA_USER}:${SOLANA_USER} /home/${SOLANA_USER}

# System tuning
echo "Applying system optimizations..."

# Increase file limits
cat <<EOF | sudo tee /etc/security/limits.d/solana.conf
${SOLANA_USER} soft nofile 1000000
${SOLANA_USER} hard nofile 1000000
${SOLANA_USER} soft nproc unlimited
${SOLANA_USER} hard nproc unlimited
EOF

# Kernel parameters
cat <<EOF | sudo tee /etc/sysctl.d/21-solana-validator.conf
net.core.rmem_default=134217728
net.core.rmem_max=134217728
net.core.wmem_default=134217728
net.core.wmem_max=134217728
vm.max_map_count=1000000
fs.nr_open=1000000
net.core.netdev_max_backlog=250000
net.core.optmem_max=4194304
net.ipv4.tcp_rmem=4096 87380 134217728
net.ipv4.tcp_wmem=4096 87380 134217728
EOF

sudo sysctl -p /etc/sysctl.d/21-solana-validator.conf

# Install sys-tuner service
sudo cp ../config/solana-sys-tuner.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable solana-sys-tuner

# Install validator service
sudo cp ../systemd/solana-validator.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable solana-validator

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo "1. Generate keys: ./scripts/setup-keys.sh"
echo "2. Fund your validator identity with SOL"
echo "3. Create vote account"
echo "4. Start validator: sudo systemctl start solana-validator"
