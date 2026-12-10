terraform {
  backend "s3" {
    bucket  = "pbl-terraform-state-257394496890"
    key     = "global/s3/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
