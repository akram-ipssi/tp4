variable "aws_region" {
  type    = string
  default = "eu-west-3"
}

variable "environment" {
  type = string
}

variable "project_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "azs" {
  type = list(string)
  default = ["eu-west-3a", "eu-west-3b"]
}

variable "bastion_allowed_cidr" {
  type    = string
  default = "0.0.0.0/0"
}
