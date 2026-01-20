#!/bin/bash

# Exit on error
set -e

# Step 1: Install Docker
echo "Installing Docker..."

# Detect distro
if [ -f /etc/debian_version ]; then
    # Debian/Ubuntu
    sudo apt update
    sudo apt install -y ca-certificates curl gnupg lsb-release

    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/$(. /etc/os-release && echo "$ID")/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/$(. /etc/os-release && echo "$ID") \
      $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

    sudo apt update
    sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

elif [ -f /etc/redhat-release ]; then
    # RHEL/CentOS/Fedora
    sudo yum install -y yum-utils
    sudo yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
    sudo yum install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
else
    echo "Unsupported OS"
    exit 1
fi

# Step 2: Start and enable Docker
echo "Starting and enabling Docker..."
sudo systemctl start docker
sudo systemctl enable docker

# Step 3: Stop Docker
echo "Stopping Docker to move data directory..."
sudo systemctl stop docker

# Step 4: Move Docker directory
echo "Moving Docker data directory..."
sudo mv /var/lib/docker /opt/docker

# Step 5: Create symbolic link
echo "Creating symbolic link from /opt/docker to /var/lib/docker..."
sudo ln -s /opt/docker /var/lib/docker

# Step 6: Start Docker again
echo "Restarting Docker..."
sudo systemctl start docker

echo "Docker installation and reconfiguration complete."