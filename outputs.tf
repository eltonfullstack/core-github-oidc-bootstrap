output "github_oidc_provider_arn" {
  description = "ARN do GitHub Actions OIDC Provider."
  value       = aws_iam_openid_connect_provider.github.arn
}