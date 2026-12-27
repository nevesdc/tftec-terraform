variable "name_prefix" {
  description = "Prefixo do nome da Storage Account (apenas letras minúsculas e números)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,19}$", var.name_prefix))
    error_message = "O prefixo deve conter apenas letras minúsculas e números, com tamanho entre 3 e 19 caracteres."
  }
}

variable "random_suffix_length" {
  description = "Quantidade de caracteres aleatórios anexados ao prefixo."
  type        = number
  default     = 5

  validation {
    condition     = var.random_suffix_length >= 1 && var.random_suffix_length <= 21
    error_message = "O sufixo aleatório deve ter entre 1 e 21 caracteres para respeitar o limite do Azure."
  }
}

variable "location" {
  description = "Região do Azure."
  type        = string
}

variable "resource_group_name" {
  description = "Nome do Resource Group."
  type        = string
}

variable "account_tier" {
  description = "Tier de desempenho da Storage Account (Standard ou Premium)."
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Tipo de replicação (LRS, GRS, RAGRS, ZRS, GZRS ou RAGZRS)."
  type        = string
  default     = "LRS"
}

variable "account_kind" {
  description = "Tipo da Storage Account (StorageV2 recomendado)."
  type        = string
  default     = "StorageV2"
}

variable "min_tls_version" {
  description = "Versão mínima de TLS permitida."
  type        = string
  default     = "TLS1_2"
}

variable "tags" {
  description = "Tags aplicadas à Storage Account."
  type        = map(string)
  default     = {}
}
