terraform {
  required_version = ">= 1.6"
  backend "s3" {
    bucket = "arcadia-tfstate"
    key    = "staging/terraform.tfstate"
    region = "eu-west-1"
  }
}

provider "aws" {
  region = var.region
}

resource "aws_db_instance" "primary" {
  identifier        = "arcadia-${var.environment}"
  engine            = "postgres"
  instance_class    = var.db_instance_class
  allocated_storage = 100
  username          = "arcadia_admin"
  password          = var.db_password
}
