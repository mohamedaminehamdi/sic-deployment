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

| Secret Name | Value | Description |
|-------------|--------|-------------|
| `AWS_ACCESS_KEY_ID` | Your access key ID | From step 2 output |
| `AWS_SECRET_ACCESS_KEY` | Your secret access key | From step 2 output |

### 4. **Test the Setup**

1. Go to **Actions** tab
2. Click **Plan Infrastructure**
3. Click **Run workflow**
4. Fill in test parameters:

   ```bash
   Project Name: test-deployment
   Domain: example.com
   Subdomain: test.example.com
   ECR Repository: 123456789012.dkr.ecr.us-west-2.amazonaws.com/test
   SSL Email: test@example.com
   SSH CIDR Blocks: 0.0.0.0/0  # ⚠️ SECURITY: Use your specific IP for production!
   ```

5. Click **Run workflow**

If it runs successfully, your setup is complete! ✅

## 🎯 **Deployment Workflow**

### **Step 1: Prepare Your Application**

```bash
# Build and push your Docker image to ECR
docker build -t my-app .
docker tag my-app:latest 123456789012.dkr.ecr.us-west-2.amazonaws.com/my-app:latest
docker push 123456789012.dkr.ecr.us-west-2.amazonaws.com/my-app:latest
```

### **Step 2: Deploy Infrastructure**

1. **Actions** → **Deploy Infrastructure** → **Run workflow**
2. Fill in your real parameters:

   ```bash
   Project Name: my-production-app
   AWS Region: us-west-2
   Instance Type: t3.small
   Domain Name: yourdomain.com
   Subdomain: app.yourdomain.com
   ECR Repository: 123456789012.dkr.ecr.us-west-2.amazonaws.com/my-app
   Container Port: 3000
   SSL Email: admin@yourdomain.com
   Create Hosted Zone: true (if you don't have one)
   SSH CIDR Blocks: YOUR.IP.ADDRESS/32 (for security)
   ```

3. **Run workflow** → Wait 5-10 minutes
4. **Your app is live!** 🎉

### **Step 3: Update Your Application**

```bash
# Build new version
docker build -t my-app:v2 .
docker tag my-app:v2 123456789012.dkr.ecr.us-west-2.amazonaws.com/my-app:latest
docker push 123456789012.dkr.ecr.us-west-2.amazonaws.com/my-app:latest

# SSH into server and redeploy
ssh -i my-production-app-key.pem ubuntu@YOUR_SERVER_IP
sudo docker pull 123456789012.dkr.ecr.us-west-2.amazonaws.com/my-app:latest
sudo docker stop my-production-app
sudo docker rm my-production-app
sudo docker run -d --restart unless-stopped -p 3000:3000 --name my-production-app 123456789012.dkr.ecr.us-west-2.amazonaws.com/my-app:latest
```

### **Step 4: Destroy When Done**

1. **Actions** → **Destroy Infrastructure** → **Run workflow**

2. Enter project name: `my-production-app`
3. Type: `DESTROY`
4. **Run workflow** → Resources cleaned up

## 🔒 **Security Best Practices**

### **IAM Permissions**

Use least privilege principle. The PowerUserAccess policy is convenient but you can create a more restrictive policy:

```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "ec2:*",
                "iam:*",
                "route53:*",
                "elasticloadbalancing:*"
            ],
            "Resource": "*"
        }
    ]
}
```

### **SSH Access**

- Use specific IP ranges instead of `0.0.0.0/0`
- Example: `YOUR.HOME.IP/32,YOUR.OFFICE.IP/32`

### **Environment Separation**

- Use different project names for different environments
- Example: `my-app-dev`, `my-app-staging`, `my-app-prod`

## 🆘 **Troubleshooting**

### **Workflow Fails at "Configure AWS Credentials"**

- ❌ **Problem**: Invalid AWS credentials
- ✅ **Solution**: Check your GitHub Secrets are correct

### **Terraform Plan Shows "No changes"**

- ❌ **Problem**: Resources already exist with same name
- ✅ **Solution**: Use different project name or destroy existing resources

### **SSL Certificate Fails**

- ❌ **Problem**: Domain not pointing to server IP
- ✅ **Solution**: Update DNS, then SSH in and run `sudo /opt/setup-ssl.sh`

### **Container Not Starting**

- ❌ **Problem**: ECR image doesn't exist or wrong port
- ✅ **Solution**: Check ECR repository URI and container port

### **Can't SSH into Server**

- ❌ **Problem**: Security group or key file issues
- ✅ **Solution**: Check SSH CIDR blocks and download key file from workflow artifacts

## 📞 **Support**

- 📋 **Check workflow logs** for detailed error messages
- 🔍 **Use Plan workflow** to test configurations
- 📊 **Monitor AWS Console** for resource status
- 🔄 **Try Destroy → Deploy** if state gets corrupted

---

**Ready to deploy? Go to Actions → Deploy Infrastructure!** 🚀
