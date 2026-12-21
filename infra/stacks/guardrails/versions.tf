terraform {
  required_version = ">= 1.10"

  # Partial backend config — real bucket name lives in gitignored backend.hcl.
  # Init with: terraform init -backend-config=backend.hcl
  backend "s3" {
    key          = "guardrails/terraform.tfstate"
    region       = "ap-northeast-1"
    encrypt      = true
    use_lockfile = true # S3 native locking, no DynamoDB
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.70"
    }
  }
}

# Default provider pinned to Tokyo.
provider "aws" {
  region = "ap-northeast-1"
}

# Billing/cost resources (CloudWatch AWS/Billing metrics, Cost Explorer) exist
# ONLY in us-east-1, so cost guardrails use this aliased provider.
provider "aws" {
  alias  = "use1"
  region = "us-east-1"
}
