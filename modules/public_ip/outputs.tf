output "public_ip_id" {
  description = "ID do Public IP."
  value       = azurerm_public_ip.this.id
}

output "ip_address" {
  description = "Endereço IP público alocado."
  value       = azurerm_public_ip.this.ip_address
}
