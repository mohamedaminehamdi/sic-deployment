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

3. **Build your static website:**
   ```bash
   # React
   npm run build
   
   # Vue
   npm run build
   
   # Angular
   ng build --configuration production
   
   # Next.js (static export)
   npm run build && npm run export
   ```

4. **Deploy your website:**
   ```bash
   ./scripts/deploy-static.sh ./build
   ```

Your website will be available at your custom domain with HTTPS!

## Supported Frameworks

| Framework | Build Command | Output Directory |
|-----------|---------------|------------------|
| React (CRA) | `npm run build` | `./build/` |
| Vue CLI | `npm run build` | `./dist/` |
| Angular | `ng build --prod` | `./dist/project-name/` |
| Next.js | `npm run build && npm run export` | `./out/` |
| Gatsby | `npm run build` | `./public/` |
| Nuxt.js | `npm run generate` | `./dist/` |
| Vite | `npm run build` | `./dist/` |

## Cost Estimation (Monthly)

- **S3 Storage:** ~$0.02 (first 50GB free)
- **CloudFront:** ~$0.50-2.00 (first 1TB free)  
- **Route53 Hosted Zone:** $0.50
- **ACM Certificate:** Free
- **Total:** ~$0.50-3.00/month for most websites

## Deployment Workflow

1. Make changes to your static website
2. Build the project (`npm run build`, etc.)
3. Deploy: `./scripts/deploy-static.sh ./build`
4. CloudFront cache invalidation happens automatically
5. Changes are live globally within 5-15 minutes

## Configuration

Edit `terraform.tfvars`:

```hcl
# Project Configuration
project_name = "my-portfolio"

# AWS Configuration  
aws_region = "us-west-2"

# Domain Configuration
domain_name    = "example.com"
subdomain_name = "portfolio.example.com"

# Route53 Configuration
create_hosted_zone = false  # Set to true if you don't have a hosted zone
```

## Outputs

After deployment, you'll get:

- **Website URL:** Your custom domain with HTTPS
- **CloudFront Distribution ID:** For cache management
- **S3 Bucket Name:** For direct file access
- **SSL Certificate ARN:** Certificate details

## Troubleshooting

**CloudFront takes time to deploy:** Initial deployment can take 15-20 minutes.

**Domain not working:** Ensure your domain's nameservers point to Route53 if you created a hosted zone.

**Build directory not found:** Make sure you've built your static website first.

**SSL certificate issues:** Certificate validation requires DNS records - ensure your domain is properly configured.
