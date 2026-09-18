output "role_name" {
  description = "Nome da IAM Role do GitHub Actions."
  value       = aws_iam_role.github_actions.name
}

output "role_arn" {
  description = "ARN da IAM Role do GitHub Actions."
  value       = aws_iam_role.github_actions.arn
}