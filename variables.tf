variable "aws_region" {
  description = "Região AWS onde os recursos do Bootstrap serão gerenciados."
  type        = string
}

variable "account_id" {
  description = "ID da conta AWS do ambiente."
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.account_id))
    error_message = "account_id deve conter exatamente 12 dígitos."
  }
}

variable "github_oidc_url" {
  description = "URL do GitHub Actions OIDC Provider."
  type        = string
}

variable "github_oidc_thumbprint" {
  description = "Thumbprint do GitHub Actions OIDC Provider."
  type        = string
}

variable "bootstrap_role_name" {
  description = "Nome da IAM Role utilizada pelo GitHub Actions para executar o Bootstrap."
  type        = string
  default     = "github-actions-oidc-bootstrap"
}