# provider "aws" {
#   region     = "us-east-1"
#   access_key = "test"
#   secret_key = "test"

#   skip_credentials_validation = true
#   skip_metadata_api_check     = true
#   skip_requesting_account_id  = true

#   endpoints {
#     ec2 = "http://localstack.local.com"
#     s3  = "http://localstack.local.com"
#   }
#   s3_use_path_style = true
# }

module "vpc" {
  source = "../modules/vpc"

  project_name    = "3_tier_app"
  vpc_cidr        = "10.0.0.0/16"
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnets = ["10.0.100.0/24", "10.0.200.0/24", "10.0.300.0/24"]
  public_subnets_az  = ["us-east-1a", "us-east-1b", "us-east-1c"]
  private_subnets_az = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

module "security-group" {
  source = "../modules/security-group"

  sg_name       = "${var.project_name}-sg"
  vpc_id        = module.vpc.tier_vpc
  ingress_ports = ["22", "80", "443"]
}

module "ec2" {
  source = "../modules/ec2"

  ami             = "ami-0c55b159cbfafe1f0"
  instance_type   = "t2.micro"
  subnet_id       = module.vpc.public_subnets[0]
  security_groups = [module.security-group.security_group_id]
}


module "s3" {
  source      = "../modules/s3"
  bucket_name = "${var.project_name}-bucket"
}

module "terraform_state_file" {
  source      = "../modules/s3"
  bucket_name = "${var.project_name}-tf-state"
  
}