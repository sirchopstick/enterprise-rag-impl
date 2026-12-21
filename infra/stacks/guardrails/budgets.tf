# E0-1: AWS Budgets alerts at $10 and $15 (monthly cost). Budgets is a global
# service; email subscribers directly (no SNS needed here).

locals {
  budget_thresholds = {
    low  = "10"
    high = "15"
  }
}

resource "aws_budgets_budget" "monthly" {
  for_each = local.budget_thresholds

  name         = "rag-monthly-${each.value}usd"
  budget_type  = "COST"
  limit_amount = each.value
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  # Alert when actual spend crosses the limit...
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]
  }

  # ...and when forecast says it will.
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }
}
