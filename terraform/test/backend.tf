
terraform {
  backend "s3" {
    bucket = "coretechfusions-test-tfstate"
    key    = "test/terraform.tfstate"
    region = "ap-south-1"
  }
}
