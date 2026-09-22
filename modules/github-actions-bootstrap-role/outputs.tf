output "role_name" {

  description = "Nome da IAM Role do GitHub Actions Bootstrap."

  value = aws_iam_role.github_actions_bootstrap.name

}

output "role_arn" {

  description = "ARN da IAM Role do GitHub Actions Bootstrap."

  value = aws_iam_role.github_actions_bootstrap.arn

}