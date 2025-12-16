# Example: Static Website Deployment with S3 + CloudFront
# Copy this to main.tf to deploy a static website instead of EC2

# Data sources
data "aws_route53_zone" "domain" {
  count = var.create_hosted_zone ? 0 : 1
  name  = var.domain_name
}

# SSL Certificate (must be in us-east-1 for CloudFront)
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}

resource "aws_acm_certificate" "website" {
  provider    = aws.us_east_1
  domain_name = var.subdomain_name
  
  subject_alternative_names = [
    var.domain_name
  ]
  
  validation_method = "DNS"
  
  tags = {
    Name    = var.project_name
    Project = var.project_name
  }
  
  lifecycle {
    create_before_destroy = true
  }
}

# Certificate validation
resource "aws_route53_record" "cert_validation" {
  for_each = {
    for dvo in aws_acm_certificate.website.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = var.create_hosted_zone ? aws_route53_zone.main[0].zone_id : data.aws_route53_zone.domain[0].zone_id
}

resource "aws_acm_certificate_validation" "website" {
  provider        = aws.us_east_1
  certificate_arn = aws_acm_certificate.website.arn
  validation_record_fqdns = [for record in aws_route53_record.cert_validation : record.fqdn]
  
  timeouts {
    create = "5m"
  }
}

# Route53 Hosted Zone (optional)
resource "aws_route53_zone" "main" {
  count = var.create_hosted_zone ? 1 : 0
  name  = var.domain_name
  
