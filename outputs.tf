output "github_oidc_provider_arn" {
  description = "ARN do GitHub Actions OIDC Provider."
  value       = aws_iam_openid_connect_provider.github.arn
}

output "core_auth_user_register_role_name" {
  description = "Nome da IAM Role do GitHub Actions."
  value       = module.core_auth_user_register.role_name
}

output "core_auth_user_register_role_arn" {
  description = "ARN da IAM Role do GitHub Actions."
  value       = module.core_auth_user_register.role_arn
}