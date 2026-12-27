output "resource_group_name" {
  value = module.rg.name
}

output "vnet_id" {
  value = module.vnet.vnet_id
}

output "subnet_id" {
  value = module.vnet.subnet_id
}

output "nsg_id" {
  value = module.nsg.nsg_id
}

output "public_ip_id" {
  value = module.public_ip.public_ip_id
}

output "public_ip_address" {
  value = module.public_ip.ip_address
}

output "vm_id" {
  value = module.linux_vm.vm_id
}

output "vm_name" {
  value = module.linux_vm.vm_name
}

output "vm_private_ip" {
  value = module.linux_vm.private_ip_address
}

output "ssh_command" {
  description = "Comando pronto para acesso SSH à VM."
  value       = "ssh ${var.vm_admin_username}@${module.public_ip.ip_address}"
  sensitive   = true
}

output "storage_account_id" {
  value = module.storage_account.storage_account_id
}

output "storage_account_name" {
  value = module.storage_account.storage_account_name
}

output "storage_account_primary_blob_endpoint" {
  value = module.storage_account.primary_blob_endpoint
}

output "dns_zone_id" {
  value = module.dns_zone.dns_zone_id
}

output "dns_zone_name" {
  value = module.dns_zone.dns_zone_name
}

output "dns_zone_name_servers" {
  value = module.dns_zone.name_servers
}
