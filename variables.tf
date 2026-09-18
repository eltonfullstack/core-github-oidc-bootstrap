variable "aws_region" {
  description = "Região AWS onde os recursos do Bootstrap serão gerenciados."
  type        = string
}

variable "github_oidc_url" {
  description = "URL do GitHub Actions OIDC Provider."
  type        = string
}

variable "github_oidc_thumbprint" {
  description = "Thumbprint do GitHub Actions OIDC Provider."
  type        = string
}