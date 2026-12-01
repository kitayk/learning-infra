provider "aws" {
  region              = "ap-northeast-1"
  allowed_account_ids = ["111122223333"]

  default_tags {
    tags = {
      Team      = "web-team"
      Env       = var.env
      ManagedBy = "terraform"
    }
  }
}
