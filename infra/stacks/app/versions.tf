terraform {
  required_version = ">= 1.10"

  # Partial backend config — real bucket name lives in gitignored backend.hcl.
  # Init with: terraform init -backend-config=backend.hcl
  backend "s3" {
    key          = "app/terraform.tfstate"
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

provider "aws" {
  region = "ap-northeast-1"
}

# CloudFront + a *custom-domain* ACM cert would require an aliased us-east-1
# provider. The portfolio uses the default *.cloudfront.net domain, so no
# us-east-1 cert is needed; add the alias here only if a custom domain lands.
