# Variables for Simple EC2 Website Deployment

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "simple-web"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# Key pair will be generated automatically - no need for manual input

variable "ssh_allowed_cidr_blocks" {
  description = "CIDR blocks allowed for SSH access"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "domain_name" {
  description = "Root domain name (e.g., example.com)"
  type        = string
}

