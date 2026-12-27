variable "pip_name" {
  description = "Nome do Public IP."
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

variable "allocation_method" {
  description = "Método de alocação do IP (Static ou Dynamic)."
  type        = string
  default     = "Static"
}

variable "sku" {
  description = "SKU do Public IP (Standard recomendado)."
  type        = string
  default     = "Standard"
}

variable "tags" {
  description = "Tags aplicadas ao Public IP."
  type        = map(string)
  default     = {}
}
