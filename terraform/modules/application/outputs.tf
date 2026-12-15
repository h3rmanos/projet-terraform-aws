output "public_ip" {
  description = "Adresse IP publique de l'instance"
  value       = aws_instance.web.public_ip
}

output "public_dns" {
  description = "Nom DNS public de l'instance"
  value       = aws_instance.web.public_dns
}
