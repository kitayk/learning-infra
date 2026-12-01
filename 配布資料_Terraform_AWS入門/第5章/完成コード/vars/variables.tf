variable "env" {
  type        = string
  default     = "dev"
  description = "環境の名前（dev か stg）"

  validation {
    condition     = var.env == "dev" || var.env == "stg"
    error_message = "env は dev か stg にしてください。"
  }
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "VPC の範囲"
}

variable "subnets" {
  type        = map(string)
  description = "サブネットの名前と範囲"
}
