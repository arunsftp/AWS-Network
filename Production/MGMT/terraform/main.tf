terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstateaccount"
    container_name       = "tfstate"
    key                  = "network/prod-mgmt.tfstate"
    use_azuread_auth     = true
  }
}

provider "aws" {
  region = var.aws_region
  default_tags { tags = local.common_tags }
}

locals {
  env  = "prod"
  name = "${var.project}-${local.env}"
  common_tags = {
    Project     = var.project
    Environment = local.env
    ManagedBy   = "terraform"
    Owner       = "platform-team"
  }
}

module "vpc" {
  source           = "../../modules/vpc"
  name             = local.name
  cidr_block       = var.vpc_cidr
  create_igw       = true
  enable_flow_logs = var.enable_flow_logs   # Disabled in dev to reduce cost
  tags             = local.common_tags
}

module "subnets" {
  source               = "../../modules/subnets"
  name                 = local.name
  vpc_id               = module.vpc.vpc_id
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  intra_subnet_cidrs   = var.intra_subnet_cidrs
  tags                 = local.common_tags
}

module "nat_gateway" {
  source = "../../modules/nat-gateway"
  name   = local.name
  
  public_subnet_ids = module.subnets.public_subnet_ids
  tags              = local.common_tags
}

module "routing" {
  source              = "../../modules/routing"
  name                = local.name
  vpc_id              = module.vpc.vpc_id
  internet_gateway_id = module.vpc.internet_gateway_id
  public_subnet_ids   = module.subnets.public_subnet_ids
  private_subnet_ids  = module.subnets.private_subnet_ids
  intra_subnet_ids    = module.subnets.intra_subnet_ids
  # All private subnets share the single dev NAT GW
  nat_gateway_ids = module.nat_gateway.nat_gateway_ids
  tags            = local.common_tags
}

module "security_groups" {
  source                = "../../modules/security-groups"
  name                  = local.name
  vpc_id                = module.vpc.vpc_id
  vpc_cidr              = var.vpc_cidr
  bastion_allowed_cidrs = var.bastion_allowed_cidrs
  tags                  = local.common_tags
}

module "endpoints" {
  source                     = "../../modules/endpoints"
  name                       = local.name
  vpc_id                     = module.vpc.vpc_id
  region                     = var.aws_region
  private_subnet_ids         = module.subnets.private_subnet_ids
  private_route_table_ids    = module.routing.private_route_table_ids
  endpoint_security_group_id = module.security_groups.endpoints_sg_id
  create_interface_endpoints = var.create_interface_endpoints
  tags                       = local.common_tags
}


# terraform import aws_vpc.main vpc-0123456789abcdef0
# terraform import module.network.aws_vpc.main vpc-0123456789abcdef0