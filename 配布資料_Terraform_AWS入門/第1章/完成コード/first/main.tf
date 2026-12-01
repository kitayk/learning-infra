provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_s3_bucket" "first" {
  bucket_prefix = "tfaws-first-"
}
