output "kke_sns_topic_name" {
  description = "Name of the SNS topic"
  value       = aws_sns_topic.nautilus_sns_topic.name
}

output "kke_role_name" {
  description = "Name of the IAM role"
  value       = aws_iam_role.nautilus_sns_role.name
}

output "kke_policy_name" {
  description = "Name of the IAM policy"
  value       = aws_iam_policy.nautilus_sns_policy.name
}