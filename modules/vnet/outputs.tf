output "vnet_id" {
  description = "ID da Virtual Network."
  value       = azurerm_virtual_network.this.id
}

output "vnet_name" {
  description = "Nome da Virtual Network."
  value       = azurerm_virtual_network.this.name
}

output "subnet_id" {
  description = "ID da Subnet criada."
  value       = azurerm_subnet.this.id
}

output "subnet_name" {
  description = "Nome da Subnet criada."
  value       = azurerm_subnet.this.name
}
