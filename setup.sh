#!/bin/bash
set -e

echo "==> Updating system packages..."
sudo apt-get update -y

# --- Node.js & npm ---
echo "==> Installing Node.js (LTS) and npm..."
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt-get install -y nodejs

echo "Node version: $(node -v)"
echo "npm version:  $(npm -v)"

# --- Yarn ---
echo "==> Installing Yarn..."
sudo npm install -g yarn
echo "Yarn version: $(yarn -v)"

# --- Git ---
echo "==> Installing Git..."
sudo apt-get install -y git
echo "Git version: $(git --version)"

# --- MongoDB (supports Ubuntu 22.04 jammy & 24.04 noble) ---
echo "==> Installing MongoDB..."
curl -fsSL https://www.mongodb.org/static/pgp/server-7.0.asc | sudo gpg -o /usr/share/keyrings/mongodb-server-7.0.gpg --dearmor
# Ubuntu 24.04 Noble uses jammy packages (official MongoDB support)
echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" \
  | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
sudo apt-get update -y
sudo apt-get install -y mongodb-org
sudo systemctl enable --now mongod
echo "MongoDB status: $(systemctl is-active mongod)"

echo ""
echo "==> All tools installed successfully!"
