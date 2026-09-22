variable "role_name" {
  description = "Nome da IAM Role utilizada pelo GitHub Actions para executar o Bootstrap."
  type        = string
}

variable "github_repository" {

  description = "Repositório GitHub autorizado a assumir a IAM Role."
  type        = string

  validation {

    condition = can(
      regex(
        "^[^/]+/[^/]+$",
        var.github_repository
      )
    )

    error_message = "github_repository deve estar no formato owner/repository."

  }

}


variable "github_oidc_subs" {

  description = "GitHub Actions OIDC subject claims autorizados a assumir a Role."
  type        = list(string)

  validation {

    condition     = length(var.github_oidc_subs) > 0
    error_message = "Pelo menos um GitHub OIDC subject deve ser informado."

  }

}

variable "oidc_provider_arn" {

  description = "ARN do GitHub OIDC Provider."
  type        = string

}

variable "terraform_state_key" {

  description = "Key do Terraform State no bucket S3."
  type        = string

}

variable "terraform_state_bucket_arn" {

  description = "ARN do bucket S3 utilizado pelo Terraform Bootstrap."
  type        = string

}


variable "terraform_state_object_arn" {

  description = "ARN do objeto do Terraform State."
  type        = string

}


variable "tags" {

  description = "Tags adicionais da IAM Role."
  type        = map(string)
  default     = {}

}