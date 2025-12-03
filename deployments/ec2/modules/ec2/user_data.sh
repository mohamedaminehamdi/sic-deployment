#!/bin/bash

# User Data Script - Install Docker, AWS CLI, Nginx and deploy from ECR
# Based on proven installation methods

set -e

# Variables from Terraform
PROJECT_NAME="${project_name}"
DOMAIN_NAME="${domain_name}"
ECR_REPOSITORY="${ecr_repository}"
CONTAINER_PORT="${container_port}"
AWS_REGION="${aws_region}"
SSL_EMAIL="${ssl_email}"

# Setup logging
LOG_FILE="/var/log/user-data.log"
exec > >(tee -a $LOG_FILE)
exec 2>&1

echo "=== Starting setup for $PROJECT_NAME ==="
echo "Domain: $DOMAIN_NAME"
echo "ECR Repository: $ECR_REPOSITORY"
echo "Container Port: $CONTAINER_PORT"
echo "AWS Region: $AWS_REGION"
echo "Time: $(date)"

# Install AWS CLI
echo "Installing AWS CLI..."
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
apt-get install unzip -y
unzip awscliv2.zip
./aws/install
rm -rf awscliv2.zip aws/
aws --version

# Install Docker
echo "Installing Docker..."
apt-get update
apt-get install ca-certificates curl -y
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

apt-get update
apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y

usermod -aG docker ubuntu
chmod 777 /var/run/docker.sock
systemctl restart docker
docker --version

# Install Nginx
echo "Installing Nginx..."
apt update && apt install nginx -y
apt install certbot python3-certbot-nginx -y

# Configure Nginx
echo "Configuring Nginx for $DOMAIN_NAME..."
cat > /etc/nginx/sites-available/$DOMAIN_NAME << EOF
server {
    listen 80;
    server_name $DOMAIN_NAME;

