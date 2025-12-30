#!/bin/bash

# Deploy Static Website to S3 + CloudFront
# Usage: ./scripts/deploy-static.sh [build-directory] [project-name]

set -e

# Configuration
BUILD_DIR="${1:-./build}"
PROJECT_NAME="${2:-$(grep '^project_name' terraform.tfvars 2>/dev/null | cut -d'"' -f2 || echo 'my-static-site')}"

echo "🚀 Deploying Static Website"
echo "=========================="
echo "📁 Build Directory: $BUILD_DIR"
echo "📝 Project Name: $PROJECT_NAME"
echo ""

# Check if build directory exists
if [ ! -d "$BUILD_DIR" ]; then
    echo "❌ Build directory not found: $BUILD_DIR"
    echo ""
    echo "💡 Common build directories:"
    echo "   React: ./build"
    echo "   Vue: ./dist"
    echo "   Angular: ./dist"
    echo "   Next.js: ./out"
    echo ""
    echo "Usage: $0 <build-directory> [project-name]"
    exit 1
fi

# Get Terraform outputs
echo "📋 Getting deployment information from Terraform..."
if ! terraform output bucket_name >/dev/null 2>&1; then
    echo "❌ Terraform outputs not found. Run 'terraform apply' first."
    exit 1
fi

BUCKET_NAME=$(terraform output -raw bucket_name 2>/dev/null)
DISTRIBUTION_ID=$(terraform output -raw cloudfront_distribution_id 2>/dev/null)
WEBSITE_URL=$(terraform output -raw website_url 2>/dev/null)

if [ -z "$BUCKET_NAME" ]; then
    echo "❌ S3 bucket name not found in Terraform outputs"
    echo "Make sure you're using the s3_static module in your configuration"
    exit 1
fi

echo "✅ Deployment targets:"
echo "   S3 Bucket: $BUCKET_NAME"
echo "   CloudFront ID: $DISTRIBUTION_ID"
echo "   Website URL: $WEBSITE_URL"
echo ""

# Sync files to S3
echo "📦 Uploading files to S3..."
aws s3 sync "$BUILD_DIR" "s3://$BUCKET_NAME" \
    --delete \
    --cache-control "public, max-age=31536000" \
    --exclude "*.html" \
    --exclude "service-worker.js" \
    --exclude "manifest.json"

# Upload HTML files with shorter cache (for SPA routing)
echo "📄 Uploading HTML files with optimized caching..."
aws s3 sync "$BUILD_DIR" "s3://$BUCKET_NAME" \
    --delete \
    --cache-control "public, max-age=0, must-revalidate" \
    --include "*.html" \
    --include "service-worker.js" \
    --include "manifest.json"

# Set correct content types for common files
echo "🔧 Setting content types..."
aws s3 cp "s3://$BUCKET_NAME" "s3://$BUCKET_NAME" \
    --recursive \
    --metadata-directive REPLACE \
    --content-type "text/css" \
    --include "*.css" 2>/dev/null || true

aws s3 cp "s3://$BUCKET_NAME" "s3://$BUCKET_NAME" \
    --recursive \
    --metadata-directive REPLACE \
    --content-type "application/javascript" \
    --include "*.js" 2>/dev/null || true

# Create invalidation for CloudFront
if [ -n "$DISTRIBUTION_ID" ]; then
    echo "🔄 Invalidating CloudFront cache..."
    INVALIDATION_ID=$(aws cloudfront create-invalidation \
        --distribution-id "$DISTRIBUTION_ID" \
        --paths "/*" \
        --query 'Invalidation.Id' \
        --output text)
    
    echo "✅ CloudFront invalidation created: $INVALIDATION_ID"
    echo "⏳ Cache invalidation may take 5-15 minutes to complete"
else
    echo "⚠️ CloudFront distribution ID not found, skipping cache invalidation"
fi

echo ""
echo "✅ Deployment completed successfully!"
echo ""
echo "📊 Deployment Summary:"
echo "   📁 Files uploaded to: s3://$BUCKET_NAME"
echo "   🌐 Website URL: $WEBSITE_URL"
echo "   ⚡ CloudFront: Global CDN enabled"
echo "   🔒 HTTPS: Enabled"
echo ""
echo "💡 Next Steps:"
echo "   1. Wait 5-15 minutes for CloudFront cache invalidation"
echo "   2. Test your website: $WEBSITE_URL"
echo "   3. Check CloudFront distribution in AWS Console if needed"
echo ""

# Optional: Open website in browser (macOS/Linux)
if command -v open >/dev/null 2>&1; then
    read -p "🌐 Open website in browser? (y/N): " OPEN_BROWSER
    if [[ $OPEN_BROWSER =~ ^[Yy]$ ]]; then
        open "$WEBSITE_URL"
    fi
elif command -v xdg-open >/dev/null 2>&1; then
    read -p "🌐 Open website in browser? (y/N): " OPEN_BROWSER
    if [[ $OPEN_BROWSER =~ ^[Yy]$ ]]; then
        xdg-open "$WEBSITE_URL"
    fi
fi

