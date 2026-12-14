variable "project" {
  description = "Nom du projet (préfixe des ressources)"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement (dev, staging, prod)"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC (sortie du composant network)"
  type        = string
}

variable "subnet_id" {
  description = "Sous-réseau public où placer l'instance (us-east-1a)"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2 (t3.micro, t3.small, t3.medium)"
  type        = string
}
