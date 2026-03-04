
provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source = "../modules/vpc"
  env = "prod"
}

module "eks" {
  source = "../modules/eks"
  env = "prod"
  subnets = module.vpc.public_subnets
  cluster_role = "REPLACE_EKS_ROLE"
}

module "rds" {
  source = "../modules/rds"
  env = "prod"
  db_user = "admin"
  db_pass = "ChangeMe123!"
}
