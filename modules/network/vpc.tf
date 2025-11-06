resource "aws_vpc" "tf-modules" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    Name         = local.Name
    Owner        = local.Owner
    Cost_Center  = local.cost_center
    Team_DL      = local.team_DL
    Environment  = local.environment
    Project_Name = local.project_name
  }
}

resource "aws_internet_gateway" "default" {
  vpc_id = aws_vpc.tf-modules.id
  tags = {
    Name = "${var.vpc_name}-IGW"
  }
}
