#!/bin/bash

# Update system packages
echo "Updating system..."
sudo apt update && sudo apt upgrade -y

# Install essential build tools
echo "Installing build essentials..."
sudo apt install -y curl git wget build-essential libssl-dev

# 1. Install Python 3 and Pip
echo "Installing Python..."
sudo apt install -y python3 python3-pip python3-venv
python3 --version

# 2. Install Node.js (using NVM - Node Version Manager)
echo "Installing NVM and Node.js..."
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
# Load NVM into current session
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm install --lts
node -v

# 3. Install Cloudflared
echo "Installing Cloudflared..."
sudo mkdir -p --mode=0755 /usr/share/keyrings
curl -fsSL https://pkg.cloudflare.com/cloudflare-main.gpg | sudo tee /usr/share/keyrings/cloudflare-main.gpg >/dev/null
echo 'deb [signed-by=/usr/share/keyrings/cloudflare-main.gpg] https://pkg.cloudflare.com/cloudflared.gpg any main' | sudo tee /etc/apt/sources.list.d/cloudflared.list
sudo apt update && sudo apt install -y cloudflared
cloudflared --version

echo "--------------------------------------"
echo "Installation Complete!"
echo "Note: You may need to restart your terminal or run 'source ~/.bashrc' to use NVM/Node."
