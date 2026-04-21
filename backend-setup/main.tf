terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.41.0"
    }
  }

  required_version = ">= 1.14.8"
}

provider "aws" {
  region  = "eu-north-1"
}

resource "aws_s3_bucket"  "nitin-terraform-state-bucket" {
  bucket =  "nitin-terraform-state-bucket"

  tags = {
    Name        = "nitin-terraform-state-bucket"
    Environment = "Dev"
  }
}

resource "aws_dynamodb_table" "lock_table" {
  name           = "LockTable"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"
  attribute {
    name = "LockID"
    type = "S"
  }

}

