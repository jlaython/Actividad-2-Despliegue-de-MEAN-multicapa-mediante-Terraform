data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
}

module "network" {
  source = "./modules/network"

  name_prefix          = var.project_name
  vpc_cidr             = var.vpc_cidr
  azs                  = local.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  tags                 = var.common_tags
}

module "security" {
  source = "./modules/security"

  name_prefix       = var.project_name
  vpc_id            = module.network.vpc_id
  allowed_ssh_cidr  = var.allowed_ssh_cidr
  mongodb_port      = var.mongodb_port
  tags              = var.common_tags
}

module "compute" {
  source = "./modules/compute"

  name_prefix                  = var.project_name
  key_name                     = var.key_name
  app_instance_type            = var.app_instance_type
  mongodb_instance_type        = var.mongodb_instance_type
  app_subnet_id                = module.network.public_subnet_ids[0]
  mongodb_subnet_id            = module.network.private_subnet_ids[0]
  app_security_group_id        = module.security.app_sg_id
  mongo_security_group_id      = module.security.mongo_sg_id
  app_port                     = var.app_port
  mongodb_port                 = var.mongodb_port
  create_iam_instance_profile  = var.create_iam_instance_profile
  tags                         = var.common_tags
}

module "alb" {
  source = "./modules/alb"

  name_prefix      = var.project_name
  vpc_id           = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  alb_sg_id        = module.security.alb_sg_id
  app_instance_id  = module.compute.app_instance_id
  tags             = var.common_tags
}
