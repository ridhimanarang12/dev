terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
   backend "s3"{
    bucket="ridhima-test-bucket18"
    key="terraform.tfstate"
    region="ap-south-1"
  }
}

provider "aws" {
  # Configuration options
  access_key=local.aws_access_key
  secret_key=local.aws_secret_key
  region=local.aws_region

}
provider "azurerm" {
  # Configuration options
}
resource "local_file" "example" {
  content         = local.content
  filename        = "${path.module}/hello.txt"
  file_permission = "0644"




}
  



resource "local_file" "test" {
  content  = "hello world new content"
  filename = "${path.module}/test.txt"

}
resource "aws_s3_bucket" "existing"{
  bucket="ridhima-test-bucket18"
}
locals {
content = "devops class"
aws_region="ap-south-1"
}