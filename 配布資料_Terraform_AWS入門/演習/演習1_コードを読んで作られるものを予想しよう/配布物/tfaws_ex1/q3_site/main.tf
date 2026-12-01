provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_s3_bucket" "site" {
  bucket_prefix = "tfaws-ex1-site-"
}

resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.site.id
  key          = "index.html"
  content      = "<h1>Hello from Terraform</h1>"
  content_type = "text/html"
}

resource "aws_s3_object" "notice" {
  bucket       = aws_s3_bucket.site.id
  key          = "notice.txt"
  content      = "index.html is ready"
  content_type = "text/plain"

  depends_on = [aws_s3_object.index]
}

output "bucket_name" {
  value = aws_s3_bucket.site.bucket
}
