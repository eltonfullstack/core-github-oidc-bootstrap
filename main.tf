resource "aws_iam_openid_connect_provider" "github" {
  url = var.github_oidc_url

  client_id_list = [
    "sts.amazonaws.com"
  ]

  thumbprint_list = [
    var.github_oidc_thumbprint
  ]

  tags = {
    fullstack = "github-oidc-provider"
  }
}

module "core_auth_user_register" {
  source = "./modules/github-actions-role"

  role_name         = "github-actions-core-auth-user-register"
  github_repository = "eltonfullstack/core-auth-user-register"

  github_oidc_subs = [
    "repo:eltonfullstack@49503437/core-auth-user-register@1338921593:ref:refs/heads/develop",
    "repo:eltonfullstack@49503437/core-auth-user-register@1338921593:ref:refs/heads/stage",
    "repo:eltonfullstack@49503437/core-auth-user-register@1338921593:ref:refs/heads/main"
  ]

  oidc_provider_arn      = aws_iam_openid_connect_provider.github.arn
  terraform_state_bucket = "core-auth-user-register"
  terraform_state_key    = "core-auth-user-register/terraform.tfstate"

  tags = {
    Environment = "global"
  }
}
