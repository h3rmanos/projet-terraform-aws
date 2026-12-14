# Déclaration des variables du composant network.
# Les valeurs sont dans terraform.tfvars (une valeur par environnement).

variable "region" {
  description = "Région AWS"
  type        = string
}

variable "project" {
  description = "Nom du projet (préfixe des ressources)"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement (dev, staging, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage d'adresses du VPC"
  type        = string
}

variable "azs" {
  description = "Zones de disponibilité utilisées"
  type        = list(string)
}

variable "public_subnets" {
  description = "Sous-réseaux publics (un par zone)"
  type        = list(string)
}

variable "private_subnets" {
  description = "Sous-réseaux privés (un par zone)"
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "true = une seule NAT partagée (dev, staging) ; false = une NAT par zone (prod)"
  type        = bool
}
