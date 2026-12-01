output "url" {
  value = "http://${aws_instance.web.public_ip}"
}

output "vpc_id" {
  value = module.network.vpc_id
}
