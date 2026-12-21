# One-time bootstrap: the S3 bucket that holds Terraform remote state for every
# other stack, locked with S3 native locking (no DynamoDB). Apply once with local
# state, then put the resulting bucket name in each stack's gitignored backend.hcl.

data "aws_caller_identity" "current" {}

locals {
  # Account id keeps the name globally unique without hardcoding it in the repo.
  state_bucket = "enterprise-rag-tfstate-apne1-${data.aws_caller_identity.current.account_id}"
}

resource "aws_s3_bucket" "state" {
  bucket = local.state_bucket
}

resource "aws_s3_bucket_versioning" "state" {
  bucket = aws_s3_bucket.state.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.state.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256" # SSE-S3, free (AWS-managed key — PLAN.md Data protection)
    }
  }
}

resource "aws_s3_bucket_public_access_block" "state" {
  bucket                  = aws_s3_bucket.state.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

output "state_bucket" {
  description = "Put this in each stack's backend.hcl (bucket = ...)."
  value       = aws_s3_bucket.state.id
}
