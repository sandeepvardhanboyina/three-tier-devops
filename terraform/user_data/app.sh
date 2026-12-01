#!/bin/bash
set -euxo pipefail

# Update package information
apt-get update -y

# Install Docker Engine and Docker Compose
apt-get install -y docker.io docker-compose-v2

# Start Docker and enable it at boot
systemctl enable --now docker

# Allow ubuntu user to run Docker commands
usermod -aG docker ubuntu

# Create application directory
mkdir -p /opt/three-tier-app

# Give ubuntu user ownership
chown -R ubuntu:ubuntu /opt/three-tier-app

# Verify Docker installation
docker --version
docker compose version
