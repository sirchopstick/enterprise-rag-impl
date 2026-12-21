# E0-2: Cost Anomaly Detection. Cost Explorer lives in us-east-1 only.

resource "aws_ce_anomaly_monitor" "services" {
  provider          = aws.use1
  name              = "rag-service-monitor"
  monitor_type      = "DIMENSIONAL"
  monitor_dimension = "SERVICE"
}

resource "aws_ce_anomaly_subscription" "alerts" {
  provider         = aws.use1
  name             = "rag-anomaly-alerts"
  frequency        = "DAILY"
  monitor_arn_list = [aws_ce_anomaly_monitor.services.arn]

  subscriber {
    type    = "EMAIL"
    address = var.alert_email
  }

  # Only alert on anomalies with >= $5 total impact (keeps noise down at this scale).
  threshold_expression {
    dimension {
      key           = "ANOMALY_TOTAL_IMPACT_ABSOLUTE"
      match_options = ["GREATER_THAN_OR_EQUAL"]
      values        = ["5"]
    }
  }
}
