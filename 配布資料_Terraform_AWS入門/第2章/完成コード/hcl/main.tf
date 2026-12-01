resource "aws_s3_bucket" "hcl" {
  bucket_prefix = "tfaws-hcl-"
  force_destroy = false
}
