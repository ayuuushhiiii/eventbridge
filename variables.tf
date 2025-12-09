variable "sns_topic_arn" {
  type        = string
  description = "SNS Topic ARN where alerts should be sent."
}

variable "environment" {
  type        = string
  description = "Environment identifier (dev, staging, prod)."
}

