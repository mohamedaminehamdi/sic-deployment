# 🔧 GitHub Actions Setup Guide

## 🚀 Quick Setup (5 minutes)

### 1. **Fork the Repository**

Click the **Fork** button on the top-right of this repository to create your own copy.

### 2. **Create AWS IAM User** (if you don't have one)

⚠️ **SECURITY WARNING**: The example below uses broad permissions for quick setup. For production, use the least-privilege policy in [SECURITY.md](SECURITY.md).

```bash
# Create IAM user for GitHub Actions
aws iam create-user --user-name github-actions-terraform

# DEVELOPMENT ONLY - Use least-privilege policy for production
aws iam attach-user-policy --user-name github-actions-terraform --policy-arn arn:aws:iam::aws:policy/PowerUserAccess

# Create access keys
aws iam create-access-key --user-name github-actions-terraform
```

**Save the output** - you'll need the `AccessKeyId` and `SecretAccessKey`.

🔒 **For Production**: Create a custom IAM policy with minimal required permissions. See [SECURITY.md](SECURITY.md) for the complete least-privilege policy.

### 3. **Add GitHub Secrets**

1. Go to your forked repository
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret** and add:

