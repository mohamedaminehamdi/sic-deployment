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

    location / {
        proxy_pass http://localhost:$CONTAINER_PORT;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
    }
}
EOF

# Enable site
ln -s /etc/nginx/sites-available/$DOMAIN_NAME /etc/nginx/sites-enabled/
nginx -t
systemctl reload nginx

# Deploy from ECR
echo "🔐 Logging in to ECR..."
ECR_REGISTRY=$(echo $ECR_REPOSITORY | cut -d'/' -f1)
aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ECR_REGISTRY

echo "🐳 Pulling and running container..."
docker pull $ECR_REPOSITORY:latest

docker run -d --restart unless-stopped -p $CONTAINER_PORT:$CONTAINER_PORT --name $PROJECT_NAME $ECR_REPOSITORY:latest

# Create SSL setup script for later execution
echo "Creating SSL setup script..."
cat > /opt/setup-ssl.sh << 'SSL_SCRIPT'
#!/bin/bash

DOMAIN_NAME="DOMAIN_PLACEHOLDER"
SSL_EMAIL="EMAIL_PLACEHOLDER"

echo "🔒 Setting up SSL certificate for $DOMAIN_NAME..."

# Wait for DNS propagation
echo "Checking DNS propagation..."
for i in {1..12}; do
    if nslookup $DOMAIN_NAME | grep -q "Address:"; then
        echo "✅ DNS resolved successfully"
        break
    fi
    echo "Waiting for DNS propagation... ($i/12)"
    if [ $i -eq 12 ]; then
        echo "❌ DNS not resolved. Please check your DNS settings."
        exit 1
    fi
    sleep 10
done

# Setup SSL certificate
echo "Requesting SSL certificate..."
certbot --nginx -d $DOMAIN_NAME --non-interactive --agree-tos --email $SSL_EMAIL

if [ $? -eq 0 ]; then
    echo "✅ SSL certificate configured successfully!"
    echo "🌐 Your site is now available at: https://$DOMAIN_NAME"
else
    echo "❌ SSL certificate setup failed. You can retry manually:"
    echo "sudo certbot --nginx -d $DOMAIN_NAME"
fi
SSL_SCRIPT

# Replace placeholders
sed -i "s/DOMAIN_PLACEHOLDER/$DOMAIN_NAME/g" /opt/setup-ssl.sh
sed -i "s/EMAIL_PLACEHOLDER/$SSL_EMAIL/g" /opt/setup-ssl.sh
chmod +x /opt/setup-ssl.sh

# Try SSL setup, but don't fail the entire setup if it doesn't work
echo "🔒 Attempting SSL certificate setup..."
set +e  # Don't exit on SSL failure
if /opt/setup-ssl.sh; then
    echo "✅ SSL certificate configured during setup"
    SSL_STATUS="✅ HTTPS configured automatically"
    WEBSITE_URL="https://$DOMAIN_NAME"
else
    echo "⚠️ SSL setup failed during user data - will be available for manual setup"
    SSL_STATUS="⚠️ HTTPS setup available via: sudo /opt/setup-ssl.sh"
    WEBSITE_URL="http://$DOMAIN_NAME"
fi
set -e  # Re-enable exit on error

echo "=== Setup completed! ==="
echo "✅ Your application is running at: $WEBSITE_URL"
echo "$SSL_STATUS"
echo "📋 To manually setup SSL later: sudo /opt/setup-ssl.sh"

# Show final status
docker ps
systemctl status nginx --no-pager -l | head -5
