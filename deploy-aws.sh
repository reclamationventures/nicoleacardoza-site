#!/usr/bin/env bash
# Deploy this static site to AWS S3 + invalidate CloudFront.
# Prereqs: awscli configured with credentials that can write the bucket + invalidate the distribution.
# Usage:  ./deploy-aws.sh <s3-bucket-name> <cloudfront-distribution-id>
set -euo pipefail

BUCKET="${1:?usage: ./deploy-aws.sh <s3-bucket> <cloudfront-distribution-id>}"
DIST="${2:?usage: ./deploy-aws.sh <s3-bucket> <cloudfront-distribution-id>}"

echo "→ Syncing files to s3://$BUCKET"
aws s3 sync . "s3://$BUCKET" \
  --delete \
  --exclude ".git/*" \
  --exclude ".github/*" \
  --exclude "deploy-aws.sh" \
  --exclude "README.md" \
  --cache-control "public,max-age=3600"

echo "→ Invalidating CloudFront distribution $DIST"
aws cloudfront create-invalidation --distribution-id "$DIST" --paths "/*" >/dev/null

echo "✓ Done. Live via your CloudFront domain (and nicoleacardoza.com once DNS points at it)."
