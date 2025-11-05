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

