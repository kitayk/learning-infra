variable "name" {
  type        = string
  description = "名前の頭に付ける文字"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC の IP アドレスの範囲"
}

variable "subnet_cidr" {
  type        = string
  description = "公開用のサブネットの IP アドレスの範囲"
}
