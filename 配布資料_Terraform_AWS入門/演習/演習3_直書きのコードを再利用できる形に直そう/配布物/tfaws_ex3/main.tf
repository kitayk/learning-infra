provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_s3_bucket" "logs" {
  bucket_prefix = "tfaws-ex3-dev-logs-"

  tags = {
    Course = "tfaws"
    Env    = "dev"
    Name   = "tfaws-ex3-dev-logs"
  }
}

resource "aws_s3_bucket_public_access_block" "logs" {
  bucket = aws_s3_bucket.logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "images" {
  bucket_prefix = "tfaws-ex3-dev-images-"

  tags = {
    Course = "tfaws"
    Env    = "dev"
    Name   = "tfaws-ex3-dev-images"
  }
}

resource "aws_s3_bucket_public_access_block" "images" {
  bucket = aws_s3_bucket.images.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "backups" {
  bucket_prefix = "tfaws-ex3-dev-backups-"

  tags = {
    Course = "tfaws"
    Env    = "dev"
    Name   = "tfaws-ex3-dev-backups"
  }
}

resource "aws_s3_bucket_public_access_block" "backups" {
  bucket = aws_s3_bucket.backups.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
