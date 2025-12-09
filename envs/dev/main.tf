terraform {
  required_version = ">= 1.6.0"

  backend "s3" {
    bucket       = "terraform-state-bobbydev-001"   # 🔹 your S3 bucket name
    key          = "envs/dev/terraform.tfstate"     # 🔹 path to state file in the bucket
    region       = "us-east-1"                      # 🔹 region for S3
    encrypt      = true                             # 🔹 encrypt state at rest
    use_lockfile = true                             # 🔹 S3-native locking (no DynamoDB needed)
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# =========================
# Network module (VPC + subnets)
# =========================
module "network" {
  source               = "../../modules/network"

  # These variables come from envs/dev/variables.tf / terraform.tfvars
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  azs                  = var.azs
}

# Security group for future ALB (public-facing)
resource "aws_security_group" "alb_sg" {
  name        = "project2-alb-sg"
  description = "Allow HTTP from internet to ALB"
  vpc_id      = module.network.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "project2-alb-sg"
  }
}

# Compute module (app EC2 instance in private subnet)
module "compute" {
  source        = "../../modules/compute"
  vpc_id        = module.network.vpc_id
  subnet_id     = module.network.public_subnet_ids[0] # Using public subnet for demo; use private in prod
  ami_id        = var.ami_id
  instance_type = var.instance_type
  app_port      = 80
  user_data     = file("${path.module}/user_data.sh")
}

# =========================
# Database module (RDS)
# =========================
module "database" {
  source             = "../../modules/database"
  vpc_id             = module.network.vpc_id
  private_subnet_ids = module.network.private_subnet_ids
  app_sg_id          = module.compute.app_sg_id

  engine         = var.db_engine
  engine_version = var.db_engine_version
  username       = var.db_username
  password       = var.db_password
}



# DB outputs
output "db_endpoint" {
  description = "RDS database endpoint"
  value       = module.database.db_endpoint
}


# Add to outputs
output "app_instance_id" {
  description = "ID of the app instance"
  value       = module.compute.app_instance_id
}

# =========================
# Outputs
# =========================

# VPC ID created by the network module
output "vpc_id" {
  description = "The ID of the VPC created for this environment"
  value       = module.network.vpc_id
}

# Public subnet IDs
output "public_subnet_ids" {
  description = "The IDs of the public subnets"
  value       = module.network.public_subnet_ids
}

# Private subnet IDs
output "private_subnet_ids" {
  description = "The IDs of the private subnets"
  value       = module.network.private_subnet_ids
}

output "app_public_ip" {
  description = "Public IP of the app instance"
  value       = module.compute.app_public_ip
}

output "app_public_dns" {
  description = "Public DNS of the app instance"
  value       = module.compute.app_public_dns
}
