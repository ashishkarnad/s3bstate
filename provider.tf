
terraform {
 backend "s3" {
   bucket = "tfstatebckend14jan"
   region = "us-east-1"
   dynamodb_table = "tfstate_lock"
   key = "global/statefile/terraform.tfstate"
   
   encrypt = true
 }
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.83.1"
    }
  }
}


provider "aws" {
  region = var.region
}