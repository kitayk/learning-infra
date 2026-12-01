provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_s3_bucket" "reports" {
  bucket_prefix = "tfaws-ex1-reports-"

  tags = {
    Course = "tfaws"
  }
}

resource "aws_s3_bucket_versioning" "reports" {
  bucket = aws_s3_bucket.reports.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "reports" {
  bucket = aws_s3_bucket.reports.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
