variable "nsg_name" {
  description = "Nome do Network Security Group."
  type        = string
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
  description = "ID da Subnet à qual o NSG será associado."
  type        = string
}

variable "security_rules" {
  description = "Lista de regras de segurança do NSG."
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
  default = []
}

variable "tags" {
  description = "Tags aplicadas ao NSG."
  type        = map(string)
  default     = {}
}
