variable "vnet_name" {
  description = "Nome da Virtual Network."
  type        = string
}

variable "address_space" {
  description = "Lista de blocos CIDR da Virtual Network."
  type        = list(string)
}

variable "location" {
  description = "Região do Azure."
  type        = string
}

variable "resource_group_name" {
  description = "Nome do Resource Group."
  type        = string
}

variable "subnet_name" {
  description = "Nome da Subnet."
  type        = string
}

variable "subnet_address_prefixes" {
  description = "Lista de prefixos CIDR da Subnet."
  type        = list(string)
}

variable "tags" {
  description = "Tags aplicadas à VNet."
  type        = map(string)
  default     = {}
}
