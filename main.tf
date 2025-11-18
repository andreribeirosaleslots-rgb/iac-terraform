terraform {

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.21.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      owner      = "andre"
      managed-by = "terraform"
    }
  }
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr         = var.vpc_cidr
  vpc_name         = var.vpc_name
  public_subnet_1  = var.public_subnet_1
  private_subnet_1 = var.private_subnet_1
}

module "security" {
  source = "./modules/security"

  sg_name        = "andre-sg"
  sg_description = "Security group criado por Andre"
  vpc_id         = module.vpc.vpc_id

  ingress_rules = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}


module "ec2" {
  source = "./modules/ec2"

  subnet_id = module.vpc.public_subnet_1_id
  sg_id     = module.security.sg_id

  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

}