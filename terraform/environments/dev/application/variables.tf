variable "region" {
  description = "Région AWS"
  type        = string
}

variable "project" {
  description = "Nom du projet"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
}

variable "state_bucket" {
  description = "Bucket S3 qui contient le state du composant network"
  type        = string
}
