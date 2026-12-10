terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "pbl-terraform-state-257394496890"
    key            = "environments/test/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "pbl-terraform-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source               = "../../modules/vpc"
  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
}

module "security" {
  source               = "../../modules/security"
  project_name         = var.project_name
  environment          = var.environment
  vpc_id               = module.vpc.vpc_id
  bastion_allowed_cidr = var.bastion_allowed_cidr
}

module "alb" {
  source             = "../../modules/alb"
  project_name       = var.project_name
  environment        = var.environment
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = slice(module.vpc.private_subnet_ids, 0, 2)
  ext_alb_sg_id      = module.security.ext_alb_sg_id
  int_alb_sg_id      = module.security.int_alb_sg_id
}

module "efs" {
  source             = "../../modules/efs"
  project_name       = var.project_name
  environment        = var.environment
  private_subnet_ids = slice(module.vpc.private_subnet_ids, 0, 2)
  wordpress_sg_id    = module.security.wordpress_sg_id
  efs_backup_policy  = var.efs_backup_policy
}

module "rds" {
  source             = "../../modules/rds"
  project_name       = var.project_name
  environment        = var.environment
  private_subnet_ids = slice(module.vpc.private_subnet_ids, 2, 4)
  rds_sg_id          = module.security.rds_sg_id
  db_name            = var.db_name
  db_username        = var.db_username
  db_password        = var.db_password
  db_instance_class  = var.db_instance_class
}

module "compute" {
  source             = "../../modules/compute"
  project_name       = var.project_name
  environment        = var.environment
  ami                = var.ami
  instance_type      = var.instance_type
  keypair            = var.keypair
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = slice(module.vpc.private_subnet_ids, 2, 4)
  bastion_sg_id      = module.security.bastion_sg_id
  nginx_sg_id        = module.security.nginx_sg_id
  wordpress_sg_id    = module.security.wordpress_sg_id
  tooling_sg_id      = module.security.tooling_sg_id
  nginx_tg_arn       = module.alb.nginx_tg_arn
  wordpress_tg_arn   = module.alb.wordpress_tg_arn
  tooling_tg_arn     = module.alb.tooling_tg_arn
}
