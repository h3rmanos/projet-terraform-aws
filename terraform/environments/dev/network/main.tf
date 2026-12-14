# Réseau de l'environnement : VPC, 2 sous-réseaux publics, 2 privés,
# Internet Gateway et NAT Gateway(s).
# On utilise le module officiel terraform-aws-modules/vpc/aws au lieu
# d'écrire chaque ressource à la main (VPC, subnets, routes...).

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "${var.project}-${var.env}" # ex : heh-dev
  cidr = var.vpc_cidr

  azs             = var.azs
  public_subnets  = var.public_subnets  # routés vers l'Internet Gateway
  private_subnets = var.private_subnets # sortie Internet via la NAT

  enable_nat_gateway = true                   # crée la/les NAT Gateway(s)
  single_nat_gateway = var.single_nat_gateway # 1 seule NAT si true, 1 par zone si false

  enable_dns_hostnames = true # exigé par les consignes
  enable_dns_support   = true

  tags = {
    Project     = var.project
    Environment = var.env
  }
}
