# Outputs for Simple EC2 Website Deployment

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = module.ec2.instance_id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.ec2.public_ip
}

output "website_url" {
  description = "URL of your website"
  value       = "https://${var.subdomain_name}"
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i ${var.project_name}-key.pem ubuntu@${module.ec2.public_ip}"
}

output "route53_zone_id" {
  description = "Route53 hosted zone ID"
  value       = module.route53.zone_id
}

output "route53_name_servers" {
  description = "Name servers for the hosted zone (if created)"
  value       = module.route53.name_servers
}

output "key_pair_name" {
  description = "Name of the generated key pair"
  value       = module.key_pair.key_name
}

output "private_key_file" {
  description = "Path to the generated private key file"
  value       = module.key_pair.private_key_filename
}

output "private_key_path" {
  description = "Full path to the generated private key file"
  value       = module.key_pair.private_key_path
}

output "management_commands" {
  description = "Useful commands to manage your deployment"
  value = {
    deploy_container = "sudo /opt/app/deploy.sh"
    setup_ssl       = "sudo /opt/app/setup-ssl.sh"
    check_status    = "sudo /opt/app/status.sh"
    view_logs       = "sudo tail -f /var/log/user-data.log"
    docker_logs     = "sudo docker logs ${var.project_name}"
  }
}
