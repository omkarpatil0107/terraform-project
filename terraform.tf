# Terraform block
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.22.1"
    }
  }
}

# Provider block
provider "aws" {
    region = "ap-south-1"
}