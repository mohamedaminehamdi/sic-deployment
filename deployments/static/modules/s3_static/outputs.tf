# S3 Static Website Module Outputs

# S3 Outputs
output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.website.bucket
}

output "bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.website.arn
}

output "bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = aws_s3_bucket.website.bucket_domain_name
}

output "bucket_regional_domain_name" {
  description = "Regional domain name of the S3 bucket"
  value       = aws_s3_bucket.website.bucket_regional_domain_name
}

# CloudFront Outputs
output "cloudfront_distribution_id" {
  description = "ID of the CloudFront distribution"
  value       = aws_cloudfront_distribution.website.id
}

output "cloudfront_distribution_arn" {
  description = "ARN of the CloudFront distribution"
  value       = aws_cloudfront_distribution.website.arn
}

output "cloudfront_domain_name" {
  description = "Domain name of the CloudFront distribution"
  value       = aws_cloudfront_distribution.website.domain_name
}

output "cloudfront_hosted_zone_id" {
  description = "CloudFront distribution hosted zone ID"
  value       = aws_cloudfront_distribution.website.hosted_zone_id
}

# Website URLs
output "website_url" {
  description = "Primary website URL"
  value       = length(var.domain_names) > 0 ? "https://${var.domain_names[0]}" : "https://${aws_cloudfront_distribution.website.domain_name}"
}

output "cloudfront_url" {
  description = "CloudFront distribution URL"
  value       = "https://${aws_cloudfront_distribution.website.domain_name}"
}

output "all_website_urls" {
  description = "All configured website URLs"
  value       = length(var.domain_names) > 0 ? [for domain in var.domain_names : "https://${domain}"] : ["https://${aws_cloudfront_distribution.website.domain_name}"]
}

# Deployment Information
output "s3_sync_command" {
  description = "AWS CLI command to sync files to S3"
  value       = "aws s3 sync ./build s3://${aws_s3_bucket.website.bucket} --delete"
}

output "cloudfront_invalidation_command" {
  description = "AWS CLI command to invalidate CloudFront cache"
  value       = "aws cloudfront create-invalidation --distribution-id ${aws_cloudfront_distribution.website.id} --paths '/*'"
}

# Route53 Outputs (if domains are configured)
output "route53_records" {
  description = "Route53 DNS records created"
  value = length(var.domain_names) > 0 ? {
    for i, domain in var.domain_names : domain => {
      name    = aws_route53_record.website[i].name
      type    = aws_route53_record.website[i].type
      zone_id = aws_route53_record.website[i].zone_id
    }
  } : {}
}

