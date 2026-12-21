terraform {
  required_version = ">= 1.10" # S3 native state locking (use_lockfile) needs >= 1.10

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.70"
    }
  }
}

# Bootstrap uses LOCAL state (chicken-and-egg: it creates the bucket every other
# stack will use as its S3 backend). Region pinned to Tokyo (never the creds' default).
provider "aws" {
  region = "ap-northeast-1"
}
