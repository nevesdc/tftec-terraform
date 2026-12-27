output "dns_zone_id" {
  description = "ID da DNS Zone criada."
  value       = azurerm_dns_zone.this.id
}

output "dns_zone_name" {
  description = "Nome da DNS Zone criada."
  value       = azurerm_dns_zone.this.name
}

output "name_servers" {
  description = "Lista de servidores NS atribuídos pelo Azure para delegação do domínio."
  value       = azurerm_dns_zone.this.name_servers
}
