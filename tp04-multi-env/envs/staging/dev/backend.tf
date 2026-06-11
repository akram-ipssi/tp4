terraform {
  backend "s3" {
    bucket       = "tf-state-akram-buckets3-formation"
    key          = "envs/dev/vpc/terraform.tfstate"
    region       = "eu-west-3"
    encrypt      = true
    use_lockfile = true
  }
}
