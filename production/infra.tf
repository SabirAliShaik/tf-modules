module "prod_vpc_1" {
  source              = "../modules/network"
  aws_region          = var.aws_region
  vpc_cidr            = var.vpc_cidr
  vpc_name            = var.vpc_name
  azs                 = var.azs
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  Main_Routing_Table  = var.Main_Routing_Table
  environment         = var.environment
  natgw_id            = module.prod_natgw_id.natgw_id
}

module "prod_natgw_id" {
  source           = "../modules/nat_gateway"
  public_subnet_id = module.prod_vpc_1.public_subnet_id_1
  vpc_name         = var.vpc_name
}
