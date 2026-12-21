# E0-4: CloudWatch billing alarm. AWS/Billing EstimatedCharges is published only
# in us-east-1, so the alarm and its SNS topic live there.

resource "aws_sns_topic" "billing" {
  provider = aws.use1
  name     = "rag-billing-alerts"
}

resource "aws_sns_topic_subscription" "billing_email" {
  provider  = aws.use1
  topic_arn = aws_sns_topic.billing.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

resource "aws_cloudwatch_metric_alarm" "billing" {
  provider            = aws.use1
  alarm_name          = "rag-estimated-charges-over-15usd"
  alarm_description   = "Estimated monthly AWS charges exceeded $15 (the budget ceiling)."
  namespace           = "AWS/Billing"
  metric_name         = "EstimatedCharges"
  dimensions          = { Currency = "USD" }
  statistic           = "Maximum"
  period              = 21600 # 6h — EstimatedCharges updates several times a day
  evaluation_periods  = 1
  comparison_operator = "GreaterThanThreshold"
  threshold           = 15
  treat_missing_data  = "notBreaching"
  alarm_actions       = [aws_sns_topic.billing.arn]
}
