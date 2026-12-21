variable "alert_email" {
  description = "Email address for cost alerts (Budgets, anomaly detection, billing alarm). Set in a gitignored *.tfvars — never commit it."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alert_email))
    error_message = "alert_email must be a valid email address."
  }
}
