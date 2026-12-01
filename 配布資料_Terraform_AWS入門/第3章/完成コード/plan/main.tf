resource "aws_s3_bucket" "main" {
  bucket_prefix = "tfaws-plan-"

  tags = {
    Course = "tfaws"
    Owner  = "team-a"
  }

  lifecycle {
    prevent_destroy = false
  }
}
