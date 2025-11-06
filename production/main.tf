#This Terraform Code Deploys Basic VPC Infra.
provider "aws" {
  region = var.aws_region
}

terraform {
  backend "s3" {
    bucket = "tf-modules-remote-state-06-nov-25"
    key    = "development/terraform.tfstate"
    region = "us-east-1"
  }
}
