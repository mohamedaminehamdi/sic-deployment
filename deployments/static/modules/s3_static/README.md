# S3 Static Website Module

This module deploys static websites using AWS S3 and CloudFront with optional custom domain and SSL certificate.

## Features

✅ **S3 Static Hosting** - Secure S3 bucket with proper access controls  
✅ **CloudFront CDN** - Global content delivery network  
✅ **Custom Domains** - Support for multiple custom domains  
✅ **SSL/TLS** - HTTPS with custom SSL certificates  
✅ **Route53 DNS** - Automatic DNS record creation  
✅ **Security** - Origin Access Control (OAC) for secure S3 access  
✅ **Caching** - Optimized cache behaviors for different file types  
✅ **Error Pages** - Custom 404 and error page handling  

## Usage

### Basic Usage (CloudFront domain only)

```hcl
module "static_website" {
  source = "./modules/s3_static"
  
  project_name = "my-portfolio"
  bucket_name  = "my-portfolio-static-site-12345"
  
  tags = {
    Project     = "my-portfolio"
    Environment = "prod"
  }
}
```

### With Custom Domain and SSL

```hcl
module "static_website" {
  source = "./modules/s3_static"
  
  project_name = "my-company-website"
  bucket_name  = "my-company-static-site-12345"
  
  # Custom domains
  domain_names      = ["example.com", "www.example.com"]
  hosted_zone_name  = "example.com"
  
  # SSL certificate (must be in us-east-1 for CloudFront)
  ssl_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
  
  # CloudFront configuration
  price_class = "PriceClass_200"  # US, Canada, Europe, Asia
  
  tags = {
    Project     = "my-company-website"
    Environment = "prod"
  }
}
```

### Advanced Configuration

```hcl
module "static_website" {
  source = "./modules/s3_static"
  
  project_name = "advanced-spa"
  bucket_name  = "advanced-spa-site-12345"
  environment  = "staging"
  
  # Custom domains
  domain_names     = ["staging.myapp.com"]
  hosted_zone_name = "myapp.com"
  
  # SSL certificate
  ssl_certificate_arn = var.ssl_certificate_arn
  
  # CloudFront settings
  price_class    = "PriceClass_All"  # Global distribution
  index_document = "index.html"
  
  # Custom error pages for SPA routing
  error_pages = [
    {
      error_code         = 404
      response_code      = 200
      response_page_path = "/index.html"  # SPA routing
    },
    {
      error_code         = 403
      response_code      = 200
      response_page_path = "/index.html"  # SPA routing
    }
  ]
  
  # Geographic restrictions
  geo_restriction_type      = "whitelist"
  geo_restriction_locations = ["US", "CA", "GB", "DE", "FR"]
  
  # S3 settings
  enable_versioning = true
  
  tags = {
    Project     = "advanced-spa"
    Environment = "staging"
    Team        = "frontend"
  }
}
```

## SSL Certificate Setup

For custom domains, you need an SSL certificate in **us-east-1** region (CloudFront requirement):

### Option 1: Request Certificate via ACM

```bash
# Request certificate (must be in us-east-1)
aws acm request-certificate \
  --domain-name example.com \
  --subject-alternative-names "*.example.com" \
  --validation-method DNS \
  --region us-east-1
```

### Option 2: Use Terraform to Request Certificate

```hcl
# Certificate must be in us-east-1 for CloudFront
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}

resource "aws_acm_certificate" "website" {
  provider    = aws.us_east_1
  domain_name = "example.com"
  
  subject_alternative_names = [
    "www.example.com"
  ]
  
  validation_method = "DNS"
  
  tags = {
    Name = "example.com"
  }
}

# Use the certificate ARN in the module
module "static_website" {
  # ... other configuration ...
  ssl_certificate_arn = aws_acm_certificate.website.arn
}
```

## Deployment

### 1. Deploy Infrastructure

```bash
terraform init
terraform plan
terraform apply
```

### 2. Upload Static Files

```bash
# Using the included deployment script
./scripts/deploy-static.sh ./build my-project-name

# Or manually with AWS CLI
aws s3 sync ./build s3://your-bucket-name --delete
aws cloudfront create-invalidation --distribution-id YOUR_DISTRIBUTION_ID --paths "/*"
```

### 3. Common Build Directories

- **React**: `./build`
- **Vue**: `./dist`
- **Angular**: `./dist/project-name`
- **Next.js**: `./out`
- **Gatsby**: `./public`

## Outputs

```hcl
# Website URLs
output "website_url" {
  value = module.static_website.website_url
}

output "cloudfront_url" {
  value = module.static_website.cloudfront_url
}

# Deployment commands
output "sync_command" {
  value = module.static_website.s3_sync_command
}

output "invalidation_command" {
  value = module.static_website.cloudfront_invalidation_command
}
```

## Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| `project_name` | Name of the project | `string` | n/a | yes |
| `bucket_name` | S3 bucket name (globally unique) | `string` | n/a | yes |
| `domain_names` | Custom domain names | `list(string)` | `[]` | no |
| `ssl_certificate_arn` | SSL certificate ARN (us-east-1) | `string` | `null` | no |
| `hosted_zone_name` | Route53 hosted zone name | `string` | `""` | no |
| `price_class` | CloudFront price class | `string` | `"PriceClass_100"` | no |
| `enable_versioning` | Enable S3 versioning | `bool` | `true` | no |
| `error_pages` | Custom error page configuration | `list(object)` | See variables.tf | no |

## Architecture

```
Internet → Route53 → CloudFront → S3 Bucket
                        ↓
                   Global Edge Locations
```

## Security Features

- ✅ **Origin Access Control (OAC)** - Secure S3 access via CloudFront only
- ✅ **Public Access Blocked** - S3 bucket is not publicly accessible
- ✅ **HTTPS Redirect** - All HTTP traffic redirected to HTTPS
- ✅ **Server-Side Encryption** - S3 objects encrypted at rest
- ✅ **Geographic Restrictions** - Optional country-based access control

## Cost Optimization

- ✅ **Efficient Caching** - Long cache times for static assets
- ✅ **Compression** - Gzip compression enabled
- ✅ **Price Classes** - Choose optimal CloudFront price class
- ✅ **S3 Lifecycle** - Optional versioning for cost control

## Examples

See the `examples/` directory for complete configuration examples:
- Basic static site
- SPA with custom domain
- Multi-environment setup

