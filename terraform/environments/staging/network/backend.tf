terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # pas de variables possibles dans le backend
  backend "s3" {
    bucket  = "heh-tfstate-dherman-staging"
    key     = "network/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}

provider "aws" {
  region = var.region
}
