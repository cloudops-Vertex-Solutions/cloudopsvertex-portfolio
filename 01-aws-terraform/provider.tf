provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "cloudopsvertex-aws-terraform-demo"
      ManagedBy   = "Terraform"
      Environment = var.environment
    }
  }
}
