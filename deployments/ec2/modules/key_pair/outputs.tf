# Key Pair Module Outputs

output "key_name" {
  description = "Name of the created key pair"
  value       = aws_key_pair.main.key_name
}

output "key_pair_id" {
  description = "The key pair ID"
  value       = aws_key_pair.main.key_pair_id
}

output "fingerprint" {
  description = "The MD5 public key fingerprint"
  value       = aws_key_pair.main.fingerprint
}

output "private_key_pem" {
  description = "Private key in PEM format"
  value       = tls_private_key.main.private_key_pem
  sensitive   = true
}

output "public_key_openssh" {
  description = "Public key in OpenSSH format"
  value       = tls_private_key.main.public_key_openssh
}

output "private_key_filename" {
  description = "Filename of the saved private key"
  value       = "${var.key_name}.pem"
}

output "private_key_path" {
  description = "Full path to the saved private key file"
  value       = "${var.output_path}/${var.key_name}.pem"
}
