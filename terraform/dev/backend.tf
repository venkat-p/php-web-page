
terraform {
  backend "s3" {
    bucket = "coretechfusions-dev-tfstate"
    key    = "dev/terraform.tfstate"
    region = "ap-south-1"
  }
}
