terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "6.75.0" }
  }
}
 
provider "aws" {
  region = "ap-south-1"
}
 
resource "aws_s3_bucket" "state_bucket" {
  bucket = "ridhima-test-new-bucket"
  }
resource "aws_secretsmanager_secret" "example" {
  name = "my-app-secret"
}
 
resource "aws_secretsmanager_secret_version" "example" {
  secret_id = aws_secretsmanager_secret.example.id
  secret_string = jsonencode({
    username = "admin"
    password = "supersecret123"
    api_key  = "abc123xyz"
  })
}

