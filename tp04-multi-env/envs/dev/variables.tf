variable "environment" {
  type    = string
  default = "dev"
}

variable "project_name" {
  type    = string
  default = "formation-terraform"
}

variable "azs" {
  type = list(string)
}

variable "vpc_cidr" {
  type = string
}
