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
  
