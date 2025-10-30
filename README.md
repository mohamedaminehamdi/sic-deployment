# 🚀 AWS Website Deployment Suite

[![Deploy Infrastructure](https://github.com/1devspace/sic-deployment/actions/workflows/deploy.yml/badge.svg)](https://github.com/1devspace/sic-deployment/actions/workflows/deploy.yml)
[![Plan Infrastructure](https://github.com/1devspace/sic-deployment/actions/workflows/plan.yml/badge.svg)](https://github.com/1devspace/sic-deployment/actions/workflows/plan.yml)

A comprehensive Terraform-based deployment solution offering two distinct deployment options: **Static Website Hosting** and **EC2 Container Deployment**.

## 📁 Project Structure

```
sic-deployment/
├── deployments/
│   ├── static/          # Static website deployment (S3 + CloudFront)
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── provider.tf
│   │   ├── terraform.tfvars.example
│   │   ├── modules/
│   │   │   └── s3_static/
│   │   ├── scripts/
│   │   │   └── deploy-static.sh
│   │   └── README.md
│   └── ec2/             # EC2 container deployment
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── provider.tf
│       ├── terraform.tfvars.example
│       ├── modules/
│       │   ├── ec2/
│       │   ├── key_pair/
│       │   ├── route53/
│       │   └── security_group/
│       └── README.md
├── GITHUB_SETUP.md
└── README.md
```

## 🎯 Deployment Options

### 🌐 Static Website Deployment (`deployments/static/`)

Perfect for:
- React, Vue, Angular applications
- Static sites, portfolios, documentation
- JAMstack applications
- Single Page Applications (SPAs)

**Architecture:**
```
Route53 DNS → CloudFront CDN → S3 Static Website
              (SSL cert)        (your static files)
```

**Features:**
- ✅ Global CDN with CloudFront
- ✅ S3 static website hosting
- ✅ Custom domain with SSL/HTTPS
- ✅ SPA routing support
- ✅ Automatic cache invalidation
- ✅ One-command deployment
- ✅ Cost-effective (~$0.50-3.00/month)

