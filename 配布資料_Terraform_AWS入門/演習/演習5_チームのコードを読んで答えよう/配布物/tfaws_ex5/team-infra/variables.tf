variable "env" {
  type        = string
  description = "環境の名前（dev か stg）"

  validation {
    condition     = contains(["dev", "stg"], var.env)
    error_message = "env は dev か stg にしてください。"
  }
}

variable "vpc_cidr" {
  type        = string
  description = "VPC の IP アドレスの範囲"
}

variable "subnet_cidr" {
  type        = string
  description = "公開用のサブネットの IP アドレスの範囲"
}

variable "instance_type" {
  type        = string
  description = "Web サーバーのインスタンスの種類"
  default     = "t3.micro"
}
