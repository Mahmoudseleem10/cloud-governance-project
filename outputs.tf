# outputs.tf

output "sns_topic_arn" {
  description = "ARN of the SNS topic"
  value       = aws_sns_topic.alerts.arn
}

output "lambda_function_name" {
  description = "Name of the Lambda function"
  value       = aws_lambda_function.compliance_check.function_name
}

output "cloudwatch_log_group" {
  description = "CloudWatch log group name"
  value       = aws_cloudwatch_log_group.main.name
}

output "eventbridge_start_rule" {
  description = "EventBridge rule for starting instances"
  value       = aws_cloudwatch_event_rule.start_instances.name
}

output "eventbridge_stop_rule" {
  description = "EventBridge rule for stopping instances"
  value       = aws_cloudwatch_event_rule.stop_instances.name
}