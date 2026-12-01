# AI に「S3 のバケットと、管理用のセキュリティグループを作って」と頼んで出てきたコード
provider "aws" {
  region     = "ap-northeast-1"
  access_key = "AKIAIOSFODNN7EXAMPLE"
  secret_key = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

resource "aws_s3_bucket" "data" {
  bucket = "my-company-data"
  acl    = "public-read"

  versioning {
    enabled = true
  }
}

resource "aws_security_group" "admin" {
  name        = "admin-sg"
  description = "Admin access"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
