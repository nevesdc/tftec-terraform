variable "vm_name" {
  description = "Nome da máquina virtual Linux."
  type        = string
}

variable "nic_name" {
  description = "Nome da interface de rede (NIC) da VM."
  type        = string
}

variable "ip_configuration_name" {
  description = "Nome da configuração de IP na NIC."
  type        = string
  default     = "internal"
}

variable "location" {
  description = "Região do Azure."
  type        = string
}

variable "resource_group_name" {
  description = "Nome do Resource Group."
  type        = string
}

variable "subnet_id" {
  description = "ID da Subnet onde a NIC será conectada."
  type        = string
}

variable "public_ip_id" {
  description = "ID do Public IP opcional a ser associado à NIC."
  type        = string
  default     = null
}

variable "private_ip_address_allocation" {
  description = "Método de alocação do IP interno (Dynamic para DHCP ou Static)."
  type        = string
  default     = "Dynamic"
}

variable "vm_size" {
  description = "SKU de tamanho da VM no Azure."
  type        = string
}

variable "admin_username" {
  description = "Usuário administrador da VM."
  type        = string
  sensitive   = true
}

variable "admin_password" {
  description = "Senha do administrador (necessária apenas se disable_password_authentication = false)."
  type        = string
  default     = null
  sensitive   = true
}

variable "disable_password_authentication" {
  description = "Define se a autenticação por senha fica desabilitada (true é o padrão recomendado)."
  type        = bool
  default     = true
}

variable "admin_ssh_public_key" {
  description = "Chave pública SSH opcional (obrigatória quando disable_password_authentication = true)."
  type        = string
  default     = null
}

variable "os_disk" {
  description = "Configurações do disco do sistema operacional."
  type = object({
    name                 = string
    caching              = string
    storage_account_type = string
  })
}

variable "source_image_reference" {
  description = "Referência da imagem do SO no Azure Marketplace."
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
}

variable "tags" {
  description = "Tags aplicadas à NIC e à VM."
  type        = map(string)
  default     = {}
}
