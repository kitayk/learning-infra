terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region              = "ap-northeast-1"
  allowed_account_ids = ["ACCOUNT_ID"]

  default_tags {
    tags = {
      Course = "tfaws"
      Env    = "dev"
    }
  }
}
