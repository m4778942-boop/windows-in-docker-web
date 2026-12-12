#!/bin/bash
# Quick setup for Codespaces storage
echo "Checking disk space..."
df -h

echo "Creating Docker data directory in /tmp..."
sudo mkdir -p /tmp/docker-data

echo "Configuring Docker daemon..."
sudo tee /etc/docker/daemon.json > /dev/null <<EOF
{
  "data-root": "/tmp/docker-data"
}
EOF

echo "Please restart your Codespace now, then run: docker info"
echo "After restart, run: docker-compose up -d"
