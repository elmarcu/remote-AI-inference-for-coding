variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "project_name" {
  type    = string
  default = "personal-llm"
}

variable "billing_email" {
  type = string
}

variable "vpn_server_cert_arn" {
  type = string
}

