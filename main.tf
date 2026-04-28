provider "aws" {
  region = var.region
}

module "MyVPC" {
  source = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  public_subnet_1_cidr = var.public_subnets[0]
  public_subnet_2_cidr = var.public_subnets[1]
  private_subnet_1_cidr = var.private_subnets[0]
  private_subnet_2_cidr = var.private_subnets[1]
  availability_zone_1 = "us-east-1a"
  availability_zone_2 = "us-east-1b"
}

module "MyALB" {
  source = "./modules/alb"
  vpc_id  = module.MyVPC.vpc_id
  public_subnet_ids = [module.MyVPC.public_subnet_1_id, module.MyVPC.public_subnet_2_id]
  log_bucket_id = "project-tf-prashant"
  region = var.region
}

module "MyEC2" {
  source = "./modules/ec2"
  vpc_id        = module.MyVPC.vpc_id
  ami_id        = var.ami
  instance_type = var.instance_type
  subnet_1_id   = module.MyVPC.private_subnet_1_id
  subnet_2_id   = module.MyVPC.private_subnet_2_id
  region        = var.region
}