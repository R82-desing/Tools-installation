#!/bin/bash
set -e

# Update package index and install Java 17
sudo apt-get update -y
sudo apt-get install -y fontconfig openjdk-17-jre

# Add the 2026 Jenkins repository key and repo
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key | \
  sudo tee /etc/apt/keyrings/jenkins-keyring.asc > /dev/null

echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | \
  sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# Install and start Jenkins
sudo apt-get update -y
sudo apt-get install -y jenkins
sudo systemctl enable --now jenkins

# Allow Jenkins user to run Docker commands
if getent group docker > /dev/null 2>&1; then
  sudo usermod -aG docker jenkins
  sudo systemctl restart jenkins
fi

echo "Jenkins installed and started successfully!"
echo "Initial Admin Password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
