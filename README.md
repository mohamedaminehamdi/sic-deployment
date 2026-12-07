# 🚀 AWS Website Deployment Suite

[![Deploy Infrastructure](https://github.com/mohamedaminehamdi/sic-deployment/actions/workflows/deploy.yml/badge.svg)](https://github.com/mohamedaminehamdi/sic-deployment/actions/workflows/deploy.yml)
[![Plan Infrastructure](https://github.com/mohamedaminehamdi/sic-deployment/actions/workflows/plan.yml/badge.svg)](https://github.com/mohamedaminehamdi/sic-deployment/actions/workflows/plan.yml)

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

### 🖥️ EC2 Container Deployment (`deployments/ec2/`)

Perfect for:
- Docker containerized applications
- Node.js, Python, Java applications
- Dynamic websites with databases
- Applications requiring server-side processing

**Architecture:**
```
Route53 DNS → EC2 Instance → Nginx → Docker Container
              (SSL cert)     (proxy)  (your app)
```

**Features:**
- ✅ EC2 instance with Docker support
- ✅ Nginx reverse proxy
- ✅ Automatic SSL via Let's Encrypt
- ✅ ECR container registry integration
- ✅ SSH access with generated keys
- ✅ Custom domain configuration
- ✅ Scalable infrastructure

## 🚀 Quick Start

### 1. Choose Your Deployment Type

**For Static Websites:**
```bash
cd deployments/static/
```

**For EC2 Container Apps:**
```bash
cd deployments/ec2/
```

### 2. Configure Your Deployment

```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your configuration
```

### 3. Deploy Infrastructure

```bash
terraform init
terraform plan
terraform apply
```

### 4. Deploy Your Application

**Static Website:**
```bash
# Build your app (React, Vue, etc.)
npm run build

# Deploy to S3 + CloudFront
./scripts/deploy-static.sh ./build
```

**EC2 Container:**
```bash
# Push your Docker image to ECR
# Then SSH into your instance
ssh -i <project-name>-key.pem ubuntu@<instance-ip>
sudo /opt/app/deploy.sh
```

## 📊 Comparison

| Feature | Static Website | EC2 Container |
|---------|----------------|---------------|
| **Cost** | ~$0.50-3.00/month | ~$8.50+/month |
| **Performance** | Global CDN | Single region |
| **Scalability** | Automatic | Manual/Auto-scaling |
| **Use Case** | Static sites, SPAs | Dynamic apps, APIs |
| **SSL** | AWS ACM (free) | Let's Encrypt (free) |
| **Deployment** | S3 sync | Docker container |
| **Database** | External services | Can host databases |

## 🎬 GitHub Actions Support

Both deployment types support GitHub Actions for automated deployment:

1. **Fork this repository**
2. **Set up AWS credentials** in GitHub Secrets
3. **Use the workflow files** in `.github/workflows/`
4. **Deploy with parameters** through GitHub Actions UI

See `GITHUB_SETUP.md` for detailed instructions.

## 🔧 Management

### Static Website
- **Deploy updates:** `./scripts/deploy-static.sh ./build`
- **Invalidate cache:** Automatic with deployment script
- **Monitor:** CloudWatch metrics for S3 and CloudFront

### EC2 Container
- **Deploy updates:** `sudo /opt/app/deploy.sh`
- **SSL renewal:** `sudo /opt/app/setup-ssl.sh`
- **Monitor:** `sudo /opt/app/status.sh`
- **Logs:** `sudo docker logs <project-name>`

## 📚 Documentation

Each deployment type has detailed documentation:

- **Static Website:** `deployments/static/README.md`
- **EC2 Container:** `deployments/ec2/README.md`
- **GitHub Actions:** `GITHUB_SETUP.md`

## 🔒 Security

Both deployment types include:
- ✅ SSL/HTTPS encryption
- ✅ Secure credential management
- ✅ Minimal permission IAM roles
- ✅ Security group configurations
- ✅ Best practice implementations

## 💰 Cost Optimization

**Static Website:**
- Leverage AWS Free Tier (S3, CloudFront)
- Pay only for actual usage
- Automatic scaling with no additional cost

**EC2 Container:**
- Start with t3.micro (free tier eligible)
- Use reserved instances for production
- Implement auto-scaling for cost efficiency

## 🚨 Important Notes

1. **Choose the right deployment type** for your application
2. **Static websites** are more cost-effective for frontend-only apps
3. **EC2 deployment** is better for dynamic applications
4. **Both support custom domains** and automatic SSL
5. **Migration between types** requires separate deployments

---

**🎉 Get started by choosing your deployment type and following the respective README!**

**Static Website:** Perfect for React, Vue, Angular apps  
**EC2 Container:** Perfect for full-stack applications
