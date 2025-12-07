# Key Pair Module

This module generates an SSH key pair for EC2 instance access. It creates a TLS private key, registers it as an AWS key pair, and saves the private key to a local file.

## Features

- 🔐 **Generates RSA 4096-bit key pair** for strong security
- 🔑 **Creates AWS key pair** resource automatically
- 💾 **Saves private key** to local file with secure permissions (0400)
- 🏷️ **Supports custom tags** for resource organization
- 🔄 **Lifecycle management** with create_before_destroy

## Usage

```hcl
module "key_pair" {
  source = "./modules/key_pair"
  
  key_name    = "my-app-key"
  output_path = "."
  
  tags = {
    Name        = "my-app-key"
    Project     = "my-app"
    Environment = "production"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| key_name | Name for the key pair | `string` | n/a | yes |
| output_path | Path where to save the private key file | `string` | `"."` | no |
| tags | Tags to apply to the key pair | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| key_name | Name of the created key pair |
| key_pair_id | The key pair ID |
| fingerprint | The MD5 public key fingerprint |
| private_key_pem | Private key in PEM format (sensitive) |
| public_key_openssh | Public key in OpenSSH format |
| private_key_filename | Filename of the saved private key |
| private_key_path | Full path to the saved private key file |

## Security Notes

- 🔒 Private key file is created with **0400 permissions** (owner read-only)
- 🔐 Private key content is marked as **sensitive** in Terraform outputs
- 📁 Add `*.pem` to your `.gitignore` to avoid committing private keys
- 🔄 Uses `create_before_destroy` lifecycle to prevent key recreation issues

## Example Output

After applying, you can access the key pair information:

```bash
terraform output key_pair_name
# Output: my-app-key

terraform output private_key_filename
# Output: my-app-key.pem

# SSH into EC2 instance
ssh -i my-app-key.pem ubuntu@YOUR_SERVER_IP
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | ~> 5.0 |
| tls | ~> 4.0 |
| local | ~> 2.0 |
