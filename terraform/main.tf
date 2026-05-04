locals {
  name_prefix = "private-isu"
}

module "network" {
  source = "./modules/network"

  name_prefix       = local.name_prefix
  availability_zone = var.availability_zone
  common_tags       = var.common_tags
}

module "security" {
  source = "./modules/security"

  name_prefix = local.name_prefix
  vpc_id      = module.network.vpc_id
  vpc_cidr    = module.network.vpc_cidr
  common_tags = var.common_tags
}

module "instances" {
  source = "./modules/instances"

  name_prefix               = local.name_prefix
  subnet_id                 = module.network.public_subnet_id
  security_group_id         = module.security.security_group_id
  server_ami_id             = var.server_ami_id
  server_instance_type      = var.server_instance_type
  server_private_ip         = var.server_private_ip
  app_repo_url              = var.app_repo_url
  app_repo_branch           = var.app_repo_branch
  app_deploy_commands       = var.app_deploy_commands
  app_service_name          = var.app_service_name
  benchmarker_ami_id        = var.benchmarker_ami_id
  benchmarker_instance_type = var.benchmarker_instance_type
  benchmarker_private_ip    = var.benchmarker_private_ip
  common_tags               = var.common_tags
}
