# EC2 Website Deployment

This deployment creates a containerized web application on AWS EC2 with automatic SSL, custom domain, and Docker container deployment.

## Features

✅ **EC2 Instance** - Reliable compute with auto-scaling potential  
✅ **Custom Domain** - Your own domain name with SSL  
✅ **Automatic SSL** - Free SSL via Let's Encrypt with auto-renewal  
✅ **Docker Support** - Container-based deployment  
✅ **ECR Integration** - Deploy from AWS ECR repositories  
✅ **Security Groups** - Configured firewall rules  
✅ **SSH Access** - Secure shell access with generated key pairs  
✅ **Route53 DNS** - Automatic DNS configuration  
✅ **User Data Scripts** - Automated server setup  

## Quick Start

1. **Configure your deployment:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your configuration
   ```

2. **Deploy infrastructure:**
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

