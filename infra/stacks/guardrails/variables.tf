variable "alert_email" {
  description = "Email address for cost alerts (Budgets, anomaly detection, billing alarm). Set in a gitignored *.tfvars — never commit it."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alert_email))
    error_message = "alert_email must be a valid email address."
  }
}

variable "anomaly_monitor_arn" {
  description = "ARN of the existing account SERVICE anomaly monitor (AWS allows one per account). Set in a gitignored *.tfvars (contains the account id)."
  type        = string
  nullable    = false
}
