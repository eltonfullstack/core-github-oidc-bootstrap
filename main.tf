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

module "github_actions_bootstrap" {
  source            = "./modules/github-actions-bootstrap-role"
  role_name         = var.bootstrap_role_name
  github_repository = "eltonfullstack/core-github-oidc-bootstrap"

  github_oidc_subs = [
    "repo:eltonfullstack@49503437/core-github-oidc-bootstrap@1375757189:ref:refs/heads/main"
  ]

  oidc_provider_arn          = aws_iam_openid_connect_provider.github.arn
  terraform_state_bucket_arn = "arn:aws:s3:::terraform-github-bootstrap-dev"
  terraform_state_key        = "terraform-github-bootstrap/terraform.tfstate"
  terraform_state_object_arn = "arn:aws:s3:::terraform-github-bootstrap-dev/terraform-github-bootstrap/terraform.tfstate"

  tags = {
    Environment = "dev"
  }

}