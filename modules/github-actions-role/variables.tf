variable "role_name" {
  description = "Nome da IAM Role utilizada pelo GitHub Actions."
  type        = string
}

variable "github_repository" {
  description = "Repositório GitHub autorizado a assumir a IAM Role."
  type        = string

  validation {
    condition     = can(regex("^[^/]+/[^/]+$", var.github_repository))
    error_message = "github_repository deve estar no formato owner/repository."
  }
}

variable "github_oidc_subs" {
  description = "GitHub Actions OIDC subject claims allowed to assume the role"

  type = list(string)

  validation {
    condition     = length(var.github_oidc_subs) > 0
    error_message = "At least one GitHub OIDC subject must be provided."
  }
}

variable "oidc_provider_arn" {
  description = "ARN do GitHub OIDC Provider."
  type        = string
}

variable "terraform_state_bucket" {
  description = "Bucket S3 utilizado pelo Terraform para armazenar o State."
  type        = string
}

variable "terraform_state_key" {
  description = "Key do State Terraform no bucket S3."
  type        = string
}

variable "tags" {
  description = "Tags adicionais da IAM Role."
  type        = map(string)
  default     = {}
}