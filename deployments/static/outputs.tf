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

output "ssl_certificate_arn" {
  description = "SSL certificate ARN"
  value       = aws_acm_certificate_validation.website.certificate_arn
}

output "route53_zone_id" {
  description = "Route53 hosted zone ID"
  value       = var.create_hosted_zone ? aws_route53_zone.main[0].zone_id : data.aws_route53_zone.domain[0].zone_id
}

output "route53_name_servers" {
  description = "Name servers for the hosted zone (if created)"
  value       = var.create_hosted_zone ? aws_route53_zone.main[0].name_servers : null
}

output "deployment_commands" {
  description = "Useful commands to manage your static deployment"
  value = {
    deploy_website = "./scripts/deploy-static.sh ./build"
    check_status   = "aws cloudfront get-distribution --id ${module.static_website.cloudfront_distribution_id}"
    invalidate_cache = "aws cloudfront create-invalidation --distribution-id ${module.static_website.cloudfront_distribution_id} --paths '/*'"
  }
}