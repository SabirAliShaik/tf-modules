aws_region          = "us-east-1"
vpc_cidr            = "10.0.0.0/16"
azs                 = ["us-east-1a", "us-east-1b", "us-east-1c"]
public_subnet_cidr  = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
private_subnet_cidr = ["10.0.10.0/24", "10.0.20.0/24", "10.0.30.0/24"]
vpc_name            = "tf-modules-demo"
Main_Routing_Table  = "Terraform_Main_table-testing"
environment         = "dev"
key_name            = "aws-login"
amis = {
  us-east-1 = "ami-0360c520857e3138f",
  us-east-2 = "ami-0b2f6494ff0b07a0e",
}
