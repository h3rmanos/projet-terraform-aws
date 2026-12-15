# test fiche 5
module "vpc" {
  #checkov:skip=CKV_TF_1:module du registry terraform, epingle par version (~> 6.0) et non par hash de commit
  #checkov:skip=CKV2_AWS_12:sg par defaut gere par le module avec 0 regle (default_security_group_ingress/egress = []), verifie dans le plan
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "${var.project}-${var.env}"
  cidr = var.vpc_cidr

  azs             = var.azs
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets

  enable_nat_gateway = true
  # true en dev/staging, false en prod
  single_nat_gateway = var.single_nat_gateway

  enable_dns_hostnames = true
  enable_dns_support   = true

  # le sg par defaut du vpc bloque tout
  manage_default_security_group  = true
  default_security_group_ingress = []
  default_security_group_egress  = []

  tags = {
    Project     = var.project
    Environment = var.env
  }
}
