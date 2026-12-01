provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_s3_bucket" "reports" {
  bucket_prefix = "tfaws-ex4-lab1-"
}

resource "aws_s3_bucket_public_access_block" "reports" {
  bucket = aws_s3_bucket.reports.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

output "bucket_name" {
  value = aws_s3_bucket.reports.bucket
}
