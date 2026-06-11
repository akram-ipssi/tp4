data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  subnet_id = module.vpc.public_subnet_ids["eu-west-3a"]

  vpc_security_group_ids = [
    module.vpc.bastion_sg_id
  ]

  tags = {
    Name        = "web-server"
    Environment = "dev"
    Project     = "formation-terraform"
    Owner       = "etudiant14"
  }

  # 🔥 IMPORTANT : tags appliqués aux volumes EBS
  volume_tags = {
    Name        = "web-server-volume"
    Environment = "dev"
    Project     = "formation-terraform"
    Owner       = "etudiant14"
  }
}
