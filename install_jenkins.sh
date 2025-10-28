#!/bin/bash

# Update package lists
sudo apt update -y

# Install Java (OpenJDK 17 recommended for Jenkins on Ubuntu 24.04)
echo "Installing OpenJDK 17..."
sudo apt install -y fontconfig openjdk-17-jre

# Verify Java installation
java --version

# Add Jenkins GPG key and repository
echo "Adding Jenkins GPG key and repository..."
sudo wget -O /usr/share/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update package lists again to include Jenkins repository
sudo apt update -y

# Install Jenkins
echo "Installing Jenkins..."
sudo apt install -y jenkins

# Start and enable Jenkins service (if not already started automatically)
sudo systemctl start jenkins
sudo systemctl enable jenkins

# Check Jenkins service status
echo "Checking Jenkins service status..."
sudo systemctl status jenkins

# Open port 8080 in UFW firewall (if UFW is active)
if command -v ufw &> /dev/null; then
    echo "Configuring UFW firewall..."
    sudo ufw allow 8080/tcp
    sudo ufw reload
else
    echo "UFW not found or not active. Skipping firewall configuration."
fi

echo "Jenkins installation complete."
echo "You can access Jenkins at http://YOUR_SERVER_IP:8080"
echo "To get the initial admin password, run: sudo cat /var/lib/jenkins/secrets/initialAdminPassword"#!/bin/bash

# Update package lists
sudo apt update -y

# Install Java (OpenJDK 17 recommended for Jenkins on Ubuntu 24.04)
echo "Installing OpenJDK 17..."
sudo apt install -y fontconfig openjdk-17-jre

# Verify Java installation
java --version

# Add Jenkins GPG key and repository
echo "Adding Jenkins GPG key and repository..."
sudo wget -O /usr/share/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update package lists again to include Jenkins repository
sudo apt update -y

# Install Jenkins
echo "Installing Jenkins..."
sudo apt install -y jenkins

# Start and enable Jenkins service (if not already started automatically)
sudo systemctl start jenkins
sudo systemctl enable jenkins

# Check Jenkins service status
echo "Checking Jenkins service status..."
sudo systemctl status jenkins

# Open port 8080 in UFW firewall (if UFW is active)
if command -v ufw &> /dev/null; then
    echo "Configuring UFW firewall..."
    sudo ufw allow 8080/tcp
    sudo ufw reload
else
    echo "UFW not found or not active. Skipping firewall configuration."
fi

echo "Jenkins installation complete."
echo "You can access Jenkins at http://YOUR_SERVER_IP:8080"
echo "To get the initial admin password, run: sudo cat /var/lib/jenkins/secrets/initialAdminPassword"
