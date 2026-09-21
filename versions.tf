terraform {
  backend "s3" {
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      fullstack = "github-actions-oidc-bootstrap"
    }
  }
}