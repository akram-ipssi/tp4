resource "aws_s3_bucket" "this" {
  bucket = "${var.project_name}-buckets3"

  tags = {
    Name        = "${var.project_name}-buckets3"
    Environment = var.environment
    Project     = var.project_name
    Owner       = "etudiant14"
  }
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = "Enabled"
  }
}
