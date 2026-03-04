
terraform {
  backend "s3" {
    bucket = "coretechfusions-prod-tfstate"
    key    = "prod/terraform.tfstate"
    region = "ap-south-1"
  }
}
