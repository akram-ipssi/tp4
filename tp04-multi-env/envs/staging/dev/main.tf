module "vpc" {
  source = "../../modules/vpc"

  environment  = "dev"
  project_name = "formation"
  vpc_cidr     = "10.10.0.0/16"
}
