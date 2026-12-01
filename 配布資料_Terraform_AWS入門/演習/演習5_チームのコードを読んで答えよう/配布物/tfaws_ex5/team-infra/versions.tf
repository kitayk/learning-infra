terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    key          = "team-infra/terraform.tfstate"
    region       = "ap-northeast-1"
    use_lockfile = true
  }
}
