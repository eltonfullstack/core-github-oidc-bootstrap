variable "aws_region" {
  description = "Região AWS onde os recursos do Bootstrap serão gerenciados."
  type        = string
  default     = "us-east-1"
}

variable "github_oidc_url" {
  description = "URL do GitHub Actions OIDC Provider."
  type        = string
  default     = "https://token.actions.githubusercontent.com"
}

variable "github_oidc_thumbprint" {
  description = "Thumbprint atual do GitHub Actions OIDC Provider."
  type        = string
  default     = "22ff89586561fc2d52f77491e9f1eff1b80be33e"
}