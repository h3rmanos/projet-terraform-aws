# Composant network - environnement dev
# Le state est stocké dans S3 (bucket de l'environnement, clé propre au composant).
# Note : un bloc backend n'accepte pas de variables, les valeurs sont donc écrites ici.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket  = "heh-tfstate-dherman-dev"
    key     = "network/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}

provider "aws" {
  region = var.region
}
