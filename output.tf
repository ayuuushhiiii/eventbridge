output "event_rule_name" {
  description = "Name of the EventBridge rule handling AWS Health events"
  value       = aws_cloudwatch_event_rule.aws_health.name
}

output "eventbridge_role_arn" {
  description = "IAM role ARN used by EventBridge to publish to SNS"
  value       = aws_iam_role.eventbridge_role.arn
}

output "sns_target_arn" {
  description = "SNS target ARN used by EventBridge"
  value       = aws_cloudwatch_event_target.sns_target.arn
}
