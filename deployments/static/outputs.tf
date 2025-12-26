# Outputs for Static Website Deployment

output "website_url" {
  description = "URL of your website"
  value       = "https://${var.subdomain_name}"
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = module.static_website.cloudfront_distribution_id
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain name"
  value       = module.static_website.cloudfront_domain_name
}

output "bucket_name" {
  description = "S3 bucket name"
  value       = module.static_website.bucket_name
}

output "bucket_website_endpoint" {
  description = "S3 bucket website endpoint"
  value       = module.static_website.bucket_website_endpoint
}

