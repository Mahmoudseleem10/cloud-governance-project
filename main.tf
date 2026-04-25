# main.tf

# ── SNS Topic ──
resource "aws_sns_topic" "alerts" {
  name = "${var.project_name}-alerts"

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# ── CloudWatch ──
resource "aws_cloudwatch_log_group" "main" {
  name              = "/${var.project_name}/${var.environment}"
  retention_in_days = 30

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

# ── Lambda ──
resource "aws_lambda_function" "compliance_check" {
  filename      = "lambda.zip"
  function_name = "${var.project_name}-compliance-check"
  role          = aws_iam_role.lambda_role.arn
  handler       = "index.handler"
  runtime       = "python3.11"

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_iam_role" "lambda_role" {
  name = "${var.project_name}-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

# ── EventBridge ──
resource "aws_cloudwatch_event_rule" "start_instances" {
  name                = "${var.project_name}-start"
  schedule_expression = "cron(0 ${var.business_hours_start} ? * MON-FRI *)"

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_cloudwatch_event_rule" "stop_instances" {
  name                = "${var.project_name}-stop"
  schedule_expression = "cron(0 ${var.business_hours_end} ? * MON-FRI *)"

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_cloudwatch_event_target" "start_target" {
  rule = aws_cloudwatch_event_rule.start_instances.name
  arn  = aws_lambda_function.compliance_check.arn
}

resource "aws_cloudwatch_event_target" "stop_target" {
  rule = aws_cloudwatch_event_rule.stop_instances.name
  arn  = aws_lambda_function.compliance_check.arn
}