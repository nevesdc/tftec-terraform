output "storage_account_id" {
  description = "ID da Storage Account."
  value       = azurerm_storage_account.this.id
}

output "storage_account_name" {
  description = "Nome final gerado para a Storage Account."
  value       = azurerm_storage_account.this.name
}

output "random_suffix" {
  description = "Sufixo aleatório de 5 caracteres gerado."
  value       = random_string.this.result
}

output "primary_blob_endpoint" {
  description = "Endpoint primário de Blob Storage."
  value       = azurerm_storage_account.this.primary_blob_endpoint
}
