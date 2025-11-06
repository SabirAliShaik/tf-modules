module "dev_ec2_1" {
  source          = "../modules/compute"
  environment     = var.environment
  amis            = var.amis
  key_name        = var.key_name
  aws_region      = var.aws_region
  vpc_name        = var.vpc_name
  sg_id           = module.dev_sg_1.sg_id
  public_subnets  = module.dev_vpc_1.public_subnet_ids
  private_subnets = module.dev_vpc_1.private_subnet_ids

}
