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

3. **SSH into your instance:**
   ```bash
   ssh -i <project-name>-key.pem ubuntu@<instance-ip>
   ```

4. **Deploy your container:**
   ```bash
   sudo /opt/app/deploy.sh
   ```

Your application will be available at your custom domain with HTTPS!

## Configuration

Edit `terraform.tfvars`:

```hcl
# Project Configuration
project_name = "my-web-app"

# AWS Configuration  
aws_region = "us-west-2"

# EC2 Configuration
instance_type = "t3.micro"

# Security Configuration
ssh_allowed_cidr_blocks = ["YOUR.IP.ADDRESS/32"]  # Restrict SSH access

# Domain Configuration
domain_name    = "example.com"
subdomain_name = "app.example.com"

# Route53 Configuration
create_hosted_zone = false

# ECR Configuration
ecr_repository = "123456789012.dkr.ecr.us-west-2.amazonaws.com/my-app"

# Application Configuration
container_port = 3000
ssl_email = "admin@example.com"
```

## Instance Types

| Type | vCPUs | RAM | Network | Use Case |
|------|-------|-----|---------|----------|
| t3.micro | 2 | 1 GB | Low to Moderate | Development, small apps |
| t3.small | 2 | 2 GB | Low to Moderate | Small production apps |
| t3.medium | 2 | 4 GB | Low to Moderate | Medium apps |
| t3.large | 2 | 8 GB | Low to Moderate | Larger apps |
| c5.large | 2 | 4 GB | Up to 10 Gbps | CPU-intensive apps |

## Cost Estimation (Monthly)

- **t3.micro:** ~$8.50/month (free tier eligible)
- **t3.small:** ~$17/month
- **t3.medium:** ~$34/month
- **Route53 Hosted Zone:** $0.50/month
- **Data Transfer:** $0.09/GB (first 1GB free)

