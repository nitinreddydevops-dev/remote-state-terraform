terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.41.0"
    }
  }
  required_version = ">= 1.14.8"
  backend "s3"{
    bucket = "nitin-terraform-state-bucket"
    region = "eu-north-1"
    key = "dev/terraform.tfstate"
    encrypt = true
    dynamodb_table = "LockTable"


}
}

# Configure the AWS Provider
provider "aws" {
  region = "eu-north-1"
}

# Create a Instance
resource "aws_instance" "instanec_created_by_terraform" {
  ami   = "ami-080254318c2d8932f"
  instance_type = "t3.micro"

  tags = {
    Name = "first_terraform_instance"


}

}

