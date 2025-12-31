# Variables for Static Website Deployment

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "static-website"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
}

variable "domain_name" {
  description = "Root domain name (e.g., example.com)"
  type        = string
}

variable "subdomain_name" {
  description = "Subdomain name (e.g., app.example.com)"
  type        = string
}

variable "create_hosted_zone" {
  description = "Whether to create a new Route53 hosted zone"
  type        = bool
  default     = false
}

variable "deployment_type" {
  description = "Type of deployment (ec2 or static)"
  type        = string
  default     = "static"
  
  validation {
    condition     = contains(["ec2", "static"], var.deployment_type)
    error_message = "Deployment type must be either 'ec2' or 'static'."
  }
}