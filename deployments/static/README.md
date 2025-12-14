# Static Website Deployment

This deployment creates a static website using AWS S3, CloudFront, and Route53 with SSL/HTTPS support.

## Features

✅ **Global CDN** - Fast loading worldwide via CloudFront  
✅ **Custom Domain** - Your own domain name with SSL  
✅ **HTTPS/SSL** - Free SSL certificate via AWS ACM  
✅ **SPA Support** - Single Page Application routing  
✅ **Automatic Deployment** - One command to deploy  
✅ **Cache Optimization** - Optimized caching for static assets  
✅ **Error Handling** - Custom 404 and error pages  
✅ **Compression** - Gzip compression enabled  
✅ **Security** - Origin Access Control, encrypted storage  

## Quick Start

1. **Configure your deployment:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your domain details
   ```

2. **Deploy infrastructure:**
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

