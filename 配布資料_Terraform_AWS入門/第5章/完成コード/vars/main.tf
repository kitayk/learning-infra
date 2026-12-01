locals {
  name = "tfaws-${var.env}"
}

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = local.name
  }
}

resource "aws_subnet" "public" {
  for_each   = var.subnets
  vpc_id     = aws_vpc.main.id
  cidr_block = each.value

  tags = {
    Name = "${local.name}-${each.key}"
  }
}

resource "aws_s3_bucket" "logs" {
  bucket_prefix = "${local.name}-logs-"
}

output "vpc_id" {
  value = aws_vpc.main.id
}
