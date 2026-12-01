terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*"]
  }
}

locals {
  common_tags = {
    Environment = var.environment
    Owner       = "Manish"
    ManagedBy   = "Terraform"
  }

}
module "network" {
  source            = "./module/network"
  environment       = var.environment
  vpc_cidr          = var.vpc_cidr
  subnet_public_01  = var.subnet_public_01
  subnet_private_01 = var.subnet_private_01
}

module "security" {
  source      = "./module/security"
  vpc_id      = module.network.vpc_info[0]
  environment = var.environment
}

module "compute" {
  source            = "./module/compute"
  subnet_public_id  = module.network.subnet_public_info[0]
  security_group_id = module.security.security_group_info[0]
  ami_id            = data.aws_ami.amazon_linux.id
  instance_type     = var.instance_type
  environment       = var.environment
}
