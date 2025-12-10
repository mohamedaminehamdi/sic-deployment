# Route53 DNS Management

# Create hosted zone if requested
resource "aws_route53_zone" "main" {
  count = var.create_hosted_zone ? 1 : 0
  name  = var.domain_name
  
  tags = merge(var.tags, {
    Name = "${var.domain_name}-zone"
  })
}

# Get existing hosted zone if not creating new one
data "aws_route53_zone" "existing" {
  count        = var.create_hosted_zone ? 0 : 1
  name         = var.domain_name
  private_zone = false
}

# Local value for zone ID
locals {
  zone_id = var.create_hosted_zone ? aws_route53_zone.main[0].zone_id : data.aws_route53_zone.existing[0].zone_id
}

# A record pointing to the EC2 instance
resource "aws_route53_record" "main" {
  zone_id = local.zone_id
  name    = var.subdomain_name
  type    = "A"
  ttl     = 300
  records = [var.target_ip]
}
