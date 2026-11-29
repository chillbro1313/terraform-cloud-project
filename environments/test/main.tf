terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "amine-tf-state-48213"
    key          = "test/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

locals {
  name = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Owner       = var.owner
  }
}

module "network" {
  source   = "../../modules/network"
  name     = local.name
  vpc_cidr = var.vpc_cidr
}

module "security" {
  source = "../../modules/security"
  name   = local.name
  vpc_id = module.network.vpc_id
}

module "load_balancer" {
  source            = "../../modules/load-balancer"
  name              = local.name
  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  alb_sg_id         = module.security.alb_sg_id
}

module "compute" {
  source             = "../../modules/compute"
  name               = local.name
  private_subnet_ids = module.network.app_subnet_ids
  app_sg_id          = module.security.app_sg_id
  instance_profile   = "LabInstanceProfile"
  target_group_arn   = module.load_balancer.target_group_arn
  instance_type      = var.instance_type
  min_size           = var.min_size
  max_size           = var.max_size
}

module "database" {
  source            = "../../modules/database"
  name              = local.name
  db_subnet_ids     = module.network.db_subnet_ids
  db_sg_id          = module.security.db_sg_id
  db_instance_class = var.db_instance_class
}

module "storage" {
  source = "../../modules/storage"
  name   = local.name
}
