terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Find latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}


# VPC MODULE
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = "10.0.0.0/16"

  public_subnet_cidrs = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  availability_zones = [
    "ap-south-1a",
    "ap-south-1b"
  ]
}


# SECURITY MODULE
module "security" {
  source = "./modules/security"

  vpc_id = module.vpc.vpc_id
}


# ALB MODULE
module "alb" {
  source = "./modules/alb"

  vpc_id = module.vpc.vpc_id

  subnet_ids = module.vpc.public_subnet_ids

  alb_sg_id = module.security.alb_sg_id
}


# ASG MODULE
module "asg" {
  source = "./modules/asg"

  ami_id = data.aws_ami.amazon_linux.id

  instance_type = var.instance_type

  subnet_ids = module.vpc.public_subnet_ids

  ec2_sg_id = module.security.ec2_sg_id

  target_group_arn = module.alb.target_group_arn
}
