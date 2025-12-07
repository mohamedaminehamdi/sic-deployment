# Simple EC2 Website Deployment - Main Configuration

# Data source for default VPC
data "aws_vpc" "default" {
  default = true
}

# Key Pair Module
module "key_pair" {
  source = "./modules/key_pair"
  
  key_name    = "${var.project_name}-key"
  output_path = path.module
  
  tags = {
    Name    = "${var.project_name}-key"
    Project = var.project_name
  }
}

# Security Group Module
module "security_group" {
  source = "./modules/security_group"
  
  name   = "${var.project_name}-sg"
  vpc_id = data.aws_vpc.default.id
  
  tags = {
    Name    = "${var.project_name}-sg"
    Project = var.project_name
  }
}

# EC2 Instance Module
module "ec2" {
  source = "./modules/ec2"
  
  name                   = "${var.project_name}-server"
  instance_type          = var.instance_type
  key_name               = module.key_pair.key_name
  vpc_id                 = data.aws_vpc.default.id
  security_group_id      = module.security_group.security_group_id
  ssh_allowed_cidr_blocks = var.ssh_allowed_cidr_blocks
  
  # Application configuration
  project_name   = var.project_name
  domain_name    = var.subdomain_name
  ecr_repository = var.ecr_repository
  container_port = var.container_port
  aws_region     = var.aws_region
  ssl_email      = var.ssl_email
  
  tags = {
    Name    = "${var.project_name}-server"
    Project = var.project_name
  }
}

# Route53 DNS Module
module "route53" {
  source = "./modules/route53"
  
  domain_name        = var.domain_name
  subdomain_name     = var.subdomain_name
  target_ip          = module.ec2.public_ip
  create_hosted_zone = var.create_hosted_zone
  
  tags = {
    Project = var.project_name
  }
}
