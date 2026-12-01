#!/bin/bash
set -euxo pipefail

# Update Ubuntu packages
apt-get update -y

# Install Java and required utilities
apt-get install -y fontconfig openjdk-21-jre curl ca-certificates gnupg docker.io

# Install Docker Compose plugin
apt-get install -y docker-compose-v2

# Enable and start Docker
systemctl enable --now docker

# Add the official Jenkins signing key
install -d -m 0755 /etc/apt/keyrings

curl -fsSL \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key \
  -o /etc/apt/keyrings/jenkins-keyring.asc

chmod 644 /etc/apt/keyrings/jenkins-keyring.asc

# Configure the Jenkins LTS repository
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  > /etc/apt/sources.list.d/jenkins.list

# Install Jenkins
apt-get update -y
apt-get install -y jenkins

# Enable and start Jenkins
systemctl enable --now jenkins

# Allow Jenkins and Ubuntu users to use Docker
usermod -aG docker jenkins
usermod -aG docker ubuntu

# Restart Jenkins to apply group membership
systemctl restart jenkins

# Verify installations
java -version
docker --version
docker compose version
systemctl is-active jenkins
