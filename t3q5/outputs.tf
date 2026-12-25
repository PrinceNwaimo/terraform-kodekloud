output "kke_iam_role_name" {
  description = "Name of the IAM role"
  value       = aws_iam_role.nautilus_role.name
}

output "kke_iam_policy_name" {
  description = "Name of the IAM policy"
  value       = aws_iam_policy.nautilus_policy.name
}