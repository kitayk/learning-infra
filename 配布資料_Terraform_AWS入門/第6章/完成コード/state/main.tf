resource "aws_s3_bucket" "main" {
  bucket_prefix = "tfaws-demo-"
}

moved {
  from = aws_s3_bucket.first
  to   = aws_s3_bucket.main
}
