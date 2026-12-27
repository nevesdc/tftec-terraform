variable "zone_name" {
  description = "Nome da zona DNS pública (ex: dominio.com.br)."
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z0-9-]+(\\.[a-zA-Z0-9-]+)+$", var.zone_name))
    error_message = "Informe um nome de domínio válido (ex: dominio.com.br), sem protocolo ou espaços."
  }
}

variable "resource_group_name" {
  description = "Nome do Resource Group onde a DNS Zone será criada."
  type        = string
}

variable "tags" {
  description = "Tags aplicadas à DNS Zone."
  type        = map(string)
  default     = {}
}
