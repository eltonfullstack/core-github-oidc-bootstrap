data "aws_iam_policy_document" "github_actions_assume_role" {

  statement {

    effect = "Allow"
    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]

    principals {

      type = "Federated"

      identifiers = [
        var.oidc_provider_arn
      ]

    }

    condition {

      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"

      values = [
        "sts.amazonaws.com"
      ]

    }

    condition {

      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values   = var.github_oidc_subs

    }

  }

}


resource "aws_iam_role" "github_actions_bootstrap" {

  name               = var.role_name
  assume_role_policy = data.aws_iam_policy_document.github_actions_assume_role.json

  tags = merge(

    {
      Project   = var.github_repository
      ManagedBy = "Terraform"
      Purpose   = "GitHub Actions OIDC Bootstrap"
    },

    var.tags

  )

}


resource "aws_iam_role_policy" "bootstrap_infrastructure" {

  name = "${var.role_name}-infrastructure"
  role = aws_iam_role.github_actions_bootstrap.id
  policy = jsonencode({

    Version = "2012-10-17"
    Statement = [

      {
        Effect = "Allow"

        Action = [

          "iam:GetRole",
          "iam:CreateRole",
          "iam:DeleteRole",
          "iam:UpdateRole",
          "iam:UpdateAssumeRolePolicy",

          "iam:PutRolePolicy",
          "iam:DeleteRolePolicy",

          "iam:AttachRolePolicy",
          "iam:DetachRolePolicy",

          "iam:ListAttachedRolePolicies",
          "iam:ListRolePolicies",
          "iam:GetRolePolicy",
          "iam:ListRoles",

          "iam:PassRole",

          "iam:ListOpenIDConnectProviders",
          "iam:GetOpenIDConnectProvider",
          "iam:CreateOpenIDConnectProvider",
          "iam:DeleteOpenIDConnectProvider",
          "iam:UpdateOpenIDConnectProviderThumbprint",
          "iam:AddClientIDToOpenIDConnectProvider",
          "iam:RemoveClientIDFromOpenIDConnectProvider",

          "iam:TagRole",
          "iam:UntagRole",

          "iam:TagOpenIDConnectProvider",
          "iam:UntagOpenIDConnectProvider"

        ]

        Resource = "*"

      },

      {
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = var.terraform_state_bucket_arn

        Condition = {

          StringLike = {

            "s3:prefix" = [
              var.terraform_state_key
            ]

          }

        }

      },

      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]

        Resource = var.terraform_state_object_arn

      }

    ]

  })

}