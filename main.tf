terraform {
  required_version = ">= 1.0"
}

resource "aws_cloudwatch_event_rule" "aws_health" {
  name        = "aws-health-events-${var.environment}"
  description = "AWS Health event rule"
  event_pattern = jsonencode({
    "source": ["aws.health"]
  })
}

resource "aws_iam_role" "eventbridge_role" {
  name = "eventbridge-to-sns-${var.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = { Service = "events.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "sns_publish_policy" {
  role = aws_iam_role.eventbridge_role.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sns:Publish"
      Resource = var.sns_topic_arn
    }]
  })
}

resource "aws_cloudwatch_event_target" "sns_target" {
  rule      = aws_cloudwatch_event_rule.aws_health.name
  arn       = var.sns_topic_arn
  role_arn  = aws_iam_role.eventbridge_role.arn
}
