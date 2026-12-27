output "vm_id" {
  description = "ID da máquina virtual."
  value       = azurerm_linux_virtual_machine.this.id
}

output "vm_name" {
  description = "Nome da máquina virtual."
  value       = azurerm_linux_virtual_machine.this.name
}

output "nic_id" {
  description = "ID da interface de rede da VM."
  value       = azurerm_network_interface.this.id
}

output "private_ip_address" {
  description = "Endereço IP privado alocado via DHCP na subnet."
  value       = azurerm_network_interface.this.private_ip_address
}

output "public_ip_address" {
  description = "Endereço IP público associado à VM."
  value       = azurerm_linux_virtual_machine.this.public_ip_address
}


