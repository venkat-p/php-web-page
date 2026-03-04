
provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source = "../modules/vpc"
  env = "test"
}

module "eks" {
  source = "../modules/eks"
  env = "test"
  subnets = module.vpc.public_subnets
  cluster_role = "REPLACE_EKS_ROLE"
}

module "rds" {
  source = "../modules/rds"
  env = "test"
  db_user = "admin"
  db_pass = "ChangeMe123!"
}
