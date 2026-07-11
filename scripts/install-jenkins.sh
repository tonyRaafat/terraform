#!/bin/bash
set -e

# Log everything for troubleshooting
exec > >(tee /var/log/user-data.log)
exec 2>&1

echo "===== Starting Jenkins installation ====="

# Update package index
apt-get update -y

# Install required packages
apt-get install -y \
    wget \
    curl \
    gnupg \
    ca-certificates \
    fontconfig \
    software-properties-common

apt install -y openjdk-21-jre
# Verify Java
java -version

wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

# Install Jenkins
apt-get update -y
apt-get install -y jenkins

# Enable and start Jenkins
systemctl daemon-reload
systemctl enable jenkins
systemctl restart jenkins


# Wait for Jenkins to start
echo "Waiting for Jenkins..."
sleep 20

systemctl status jenkins --no-pager

echo ""
echo "======================================"
echo "Jenkins Initial Admin Password:"
cat /var/lib/jenkins/secrets/initialAdminPassword || true
echo "======================================"

echo "Installation completed."