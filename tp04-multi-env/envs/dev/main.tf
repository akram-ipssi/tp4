module "vpc" {
  source = "../../modules/vpc"

  environment  = "dev"
  project_name = "formation"
  vpc_cidr     = "10.10.0.0/16"
}

module "s3" {
  source = "../../modules/s3"

  bucket_name  = "akram-buckets3"
  environment  = var.environment
  project_name = var.project_name
  versioning   = true
}
