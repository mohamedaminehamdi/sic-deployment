# 🚀 GitHub Actions Workflows

This repository includes comprehensive GitHub Actions workflows for both **Static Website** and **EC2 Container** deployments.

## 📁 Available Workflows

### 🌐 Static Website Workflows

#### 🚀 Deploy Static Website (`deploy-static.yml`)
**Full infrastructure deployment + content upload**
- ✅ Creates S3 bucket, CloudFront distribution, SSL certificate
- ✅ Builds your static website (React, Vue, Angular, etc.)
- ✅ Uploads content to S3 with optimized caching
- ✅ Invalidates CloudFront cache automatically
- 🎯 **Use for**: Initial deployment or infrastructure changes

#### 📤 Deploy Static Content (`deploy-static-content.yml`)
**Content-only updates (faster)**
- ✅ Builds and uploads static files to existing infrastructure
- ✅ Optimized caching for static assets vs HTML
- ✅ CloudFront cache invalidation
- 🎯 **Use for**: Quick content updates without infrastructure changes

#### 📋 Plan Static Website (`plan-static.yml`)
**Preview changes before deployment**
- ✅ Shows what resources will be created/modified
- ✅ Cost estimation with Infracost (optional)
- ✅ Security scanning with tfsec
- ✅ Runs automatically on pull requests
- 🎯 **Use for**: Reviewing changes before applying

#### 💥 Destroy Static Website (`destroy-static.yml`)
**Complete infrastructure cleanup**
- ✅ Safely removes all AWS resources
- ✅ Empties S3 buckets before deletion
- ✅ Requires typing "DESTROY" to confirm
- 🎯 **Use for**: Cleaning up test deployments or ending projects

### 🖥️ EC2 Container Workflows

#### 🚀 Deploy EC2 Infrastructure (`deploy.yml`)
**Full EC2 container deployment**
- ✅ Creates EC2 instance, security groups, key pairs
- ✅ Configures Docker, Nginx, SSL certificates
- ✅ Sets up Route53 DNS records
- ✅ Generates SSH key for server access
- 🎯 **Use for**: Containerized applications requiring server-side processing

#### 📋 Plan EC2 Infrastructure (`plan.yml`)
**Preview EC2 deployment changes**
- ✅ Shows infrastructure changes before deployment
- ✅ Validates Terraform configuration
- ✅ Runs on pull requests to EC2 deployment files
- 🎯 **Use for**: Reviewing EC2 infrastructure changes

#### 💥 Destroy EC2 Infrastructure (`destroy.yml`)
**Complete EC2 cleanup**
- ✅ Terminates EC2 instances and associated resources
- ✅ Requires "DESTROY" confirmation
- ✅ Cleans up security groups, key pairs, DNS records
- 🎯 **Use for**: Removing EC2 deployments

## 🎯 Workflow Selection Guide

### Choose Static Website Workflows When:
- ✅ Building React, Vue, Angular, or other frontend frameworks
- ✅ Creating portfolios, documentation sites, or JAMstack apps
- ✅ Need global CDN performance
- ✅ Want minimal costs (~$0.50-3.00/month)
- ✅ Don't need server-side processing

### Choose EC2 Container Workflows When:
- ✅ Running Docker containers with APIs or databases
- ✅ Need server-side processing (Node.js, Python, Java apps)
- ✅ Require SSH access to servers
- ✅ Building full-stack applications
- ✅ Need more control over the runtime environment

## 🔧 Setup Instructions

### 1. Fork Repository
Click the "Fork" button to create your own copy.

### 2. Configure AWS Credentials
Go to **Settings** → **Secrets and variables** → **Actions** and add:
```
AWS_ACCESS_KEY_ID = your_access_key_id
AWS_SECRET_ACCESS_KEY = your_secret_access_key
```

### 3. Optional: Add Infracost API Key
For cost estimation in plan workflows:
```
INFRACOST_API_KEY = your_infracost_api_key
```

## 🚀 Quick Start Examples

### Static Website Deployment
1. Go to **Actions** → **Deploy Static Website**
2. Fill in parameters:
   ```
   Project Name: my-portfolio
   AWS Region: us-west-2
   Domain Name: example.com
   Subdomain: portfolio.example.com
   Build Command: npm run build
   Build Directory: ./build
   ```
3. Click **Run workflow**

### EC2 Container Deployment
1. Go to **Actions** → **Deploy EC2 Infrastructure**
2. Fill in parameters:
   ```
   Project Name: my-api
   AWS Region: us-west-2
   Instance Type: t3.micro
   Domain Name: example.com
   Subdomain: api.example.com
   ECR Repository: 123456789012.dkr.ecr.us-west-2.amazonaws.com/my-api
   ```
3. Click **Run workflow**

## 🔄 Workflow Dependencies

```mermaid
graph TD
    A[Plan Static Website] --> B[Deploy Static Website]
    B --> C[Deploy Static Content]
    B --> D[Destroy Static Website]
    
    E[Plan EC2 Infrastructure] --> F[Deploy EC2 Infrastructure]
    F --> G[Destroy EC2 Infrastructure]
    
    H[Pull Request] --> A
    H --> E
```

## 📊 Workflow Comparison

| Feature | Static Workflows | EC2 Workflows |
|---------|------------------|---------------|
| **Deployment Time** | 5-10 minutes | 10-15 minutes |
| **Cost** | $0.50-3.00/month | $8.50+/month |
| **Scalability** | Automatic | Manual/Auto-scaling |
| **SSL Setup** | Automatic (ACM) | Automatic (Let's Encrypt) |
| **Content Updates** | Instant with content workflow | Requires container rebuild |
| **Global Performance** | CloudFront CDN | Single region |
| **Server Access** | No SSH needed | SSH access included |

## 🛡️ Security Features

### Static Website Security
- ✅ Origin Access Control (OAC) for S3
- ✅ SSL/TLS via AWS Certificate Manager
- ✅ Secure bucket policies
- ✅ CloudFront security headers

### EC2 Security
- ✅ Security groups with minimal permissions
- ✅ Generated SSH key pairs
- ✅ SSL certificates via Let's Encrypt
- ✅ IAM roles with least privilege

## 🔍 Troubleshooting

### Common Issues
1. **AWS Credentials**: Ensure secrets are properly set
2. **Domain Configuration**: Verify domain ownership for SSL
3. **Resource Limits**: Check AWS service limits
4. **Terraform State**: Download artifacts for state recovery

### Getting Help
- Check workflow logs in GitHub Actions
- Review AWS CloudWatch logs
- Consult deployment-specific README files
- Check AWS Console for resource status

## 📚 Additional Resources

- **Static Deployment Guide**: `deployments/static/README.md`
- **EC2 Deployment Guide**: `deployments/ec2/README.md`
- **GitHub Actions Setup**: `GITHUB_SETUP.md`
- **Main Project README**: `README.md`

---

**🎉 Choose your deployment type and start building!**
