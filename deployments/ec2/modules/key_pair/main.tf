# Key Pair Module - Generate SSH key pair for EC2 access

# Generate TLS private key
resource "tls_private_key" "main" {
  algorithm = "RSA"
  rsa_bits  = 4096

  lifecycle {
    create_before_destroy = true
  }
}

# Create AWS key pair using the generated public key
resource "aws_key_pair" "main" {
  key_name   = var.key_name
  public_key = tls_private_key.main.public_key_openssh

  tags = var.tags

  lifecycle {
    create_before_destroy = true
  }
}

# Save private key to local file
resource "local_file" "private_key" {
  content         = tls_private_key.main.private_key_pem
  filename        = "${var.output_path}/${var.key_name}.pem"
  file_permission = "0400"

  depends_on = [tls_private_key.main]
}
