variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "vnet_address_space" {
  type = list(string)
}

variable "subnet_name" {
  type = string
}

variable "subnet_address_prefixes" {
  type = list(string)
}

variable "nsg_name" {
  type = string
}

variable "nsg_security_rules" {
  description = "Se destination_address_prefix for null, o locals.tf injeta automaticamente o IP privado da VM."
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = optional(string)
  }))
}

variable "public_ip_name" {
  type = string
}

variable "public_ip_allocation_method" {
  type    = string
  default = "Static"
}

variable "public_ip_sku" {
  type    = string
  default = "Standard"
}

variable "vm_name" {
  type = string
}

variable "vm_nic_name" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "vm_private_ip_allocation" {
  type    = string
  default = "Dynamic"
}

variable "vm_admin_username" {
  description = "Usuário administrador da VM Linux."
  type        = string
  sensitive   = true
}

variable "vm_admin_password" {
  description = "Senha do usuário administrador da VM Linux."
  type        = string
  default     = null
  sensitive   = true
}

variable "vm_disable_password_authentication" {
  type    = bool
  default = true
}

variable "vm_admin_ssh_public_key" {
  type    = string
  default = null
}

variable "vm_os_disk" {
  type = object({
    name                 = string
    caching              = string
    storage_account_type = string
  })
}

variable "vm_source_image_reference" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "storage_account_name_prefix" {
  type = string
}

variable "storage_account_random_length" {
  type    = number
  default = 5
}

variable "storage_account_tier" {
  type    = string
  default = "Standard"
}

variable "storage_account_replication_type" {
  type    = string
  default = "LRS"
}

variable "dns_zone_name" {
  type = string
}

variable "azure_subscription_id" {
  description = "ID da assinatura do Azure."
  type        = string
  sensitive   = true
}

variable "azure_client_id" {
  description = "Application (Client) ID do Service Principal."
  type        = string
  sensitive   = true
}

variable "azure_client_secret" {
  description = "Client Secret do Service Principal."
  type        = string
  sensitive   = true
}

variable "azure_tenant_id" {
  description = "Directory (Tenant) ID do Microsoft Entra ID."
  type        = string
  sensitive   = true
}
