variable "github_repo" {
  description = "GitHub repo allowed to assume the CI role, as owner/name."
  type        = string

  validation {
    condition     = can(regex("^[^/]+/[^/]+$", var.github_repo))
    error_message = "github_repo must be in the form owner/name."
  }
}

variable "github_branch" {
  description = "Branch whose workflow runs may assume the role (deploy branch)."
  type        = string
  default     = "main"
}

variable "role_name" {
  description = "Name of the CI deploy role."
  type        = string
  default     = "enterprise-rag-ci-deploy"
}
