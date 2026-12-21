# GitHub Actions OIDC identity provider.
# Lets CI assume an IAM role with no long-lived access keys.
# AWS now validates GitHub's token against its trusted CA store, so no
# thumbprint_list is required with a current provider version.
resource "aws_iam_openid_connect_provider" "github" {
  url             = "https://token.actions.githubusercontent.com"
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = []
}

# Trust: only workflow runs from this repo + branch may assume the role.
data "aws_iam_policy_document" "ci_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:${var.github_repo}:ref:refs/heads/${var.github_branch}"]
    }
  }
}

resource "aws_iam_role" "ci_deploy" {
  name               = var.role_name
  assume_role_policy = data.aws_iam_policy_document.ci_trust.json
}

# Deploy permissions are intentionally NOT attached yet.
#
# Least-privilege requires knowing exactly which resources CI provisions, which
# is only settled as the app stacks land (M2: network/data/app). Attach a
# scoped policy per stack then — do not grant a broad managed policy here.
#
# Until then this role can authenticate but do nothing, which is the correct
# posture for a role with no deploy target.
