# Sorties lues par le composant application via terraform_remote_state.

output "vpc_id" {
  description = "ID du VPC"
  value       = module.vpc.vpc_id
}

output "public_subnets" {
  description = "IDs des sous-réseaux publics"
  value       = module.vpc.public_subnets
}

output "private_subnets" {
  description = "IDs des sous-réseaux privés"
  value       = module.vpc.private_subnets
}
