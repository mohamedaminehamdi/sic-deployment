output "zone_id" {
  description = "Route53 hosted zone ID"
  value       = local.zone_id
}

output "name_servers" {
  description = "Name servers for the hosted zone (if created)"
  value       = var.create_hosted_zone ? aws_route53_zone.main[0].name_servers : null
}

output "record_fqdn" {
  description = "FQDN of the created DNS record"
  value       = aws_route53_record.main.fqdn
}
