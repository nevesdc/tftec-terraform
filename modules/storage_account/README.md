# Módulo: `storage_account`

Provisiona uma Azure Storage Account (`StorageV2`) com nome globalmente único gerado pela concatenação de um prefixo definido pelo usuário e um sufixo aleatório (letras minúsculas e números) criado via provider `hashicorp/random`.

## Providers Requeridos

* `hashicorp/azurerm`
* `hashicorp/random` (`>= 3.6.0`)

## Recursos Criados

* `random_string.this`
* `azurerm_storage_account.this`

## Inputs

| Nome | Descrição | Tipo | Default | Obrigatório |
| :--- | :--- | :--- | :--- | :---: |
| `name_prefix` | Prefixo do nome (apenas `a-z` e `0-9`, de 3 a 19 caracteres). | `string` | n/a | Sim |
| `random_suffix_length` | Quantidade de caracteres aleatórios anexados ao prefixo (de 1 a 21). | `number` | `5` | Não |
| `location` | Região do Azure. | `string` | n/a | Sim |
| `resource_group_name` | Nome do Resource Group. | `string` | n/a | Sim |
| `account_tier` | Tier de desempenho (`Standard` ou `Premium`). | `string` | `"Standard"` | Não |
| `account_replication_type` | Replicação (`LRS`, `GRS`, `RAGRS`, `ZRS`, `GZRS` ou `RAGZRS`). | `string` | `"LRS"` | Não |
| `account_kind` | Tipo da Storage Account (`StorageV2` recomendado). | `string` | `"StorageV2"` | Não |
| `min_tls_version` | Versão mínima de TLS permitida. | `string` | `"TLS1_2"` | Não |
| `tags` | Tags aplicadas à Storage Account. | `map(string)` | `{}` | Não |

### Validações e Regras de Nomenclatura

* O nome final (`${var.name_prefix}${random_string.this.result}`) deve respeitar o limite do Azure de **3 a 24 caracteres**, somente letras minúsculas e números.
* O sufixo gerado por `random_string.this` fica salvo no `terraform.tfstate` e **não muda** em execuções futuras, a menos que `random_suffix_length` ou `name_prefix` sejam alterados (o que força recriação da Storage Account).

## Outputs

| Nome | Descrição |
| :--- | :--- |
| `storage_account_id` | ID da Storage Account. |
| `storage_account_name` | Nome final gerado para a Storage Account. |
| `random_suffix` | Sufixo aleatório gerado pelo `random_string`. |
| `primary_blob_endpoint` | Endpoint primário de Blob Storage. |

## Exemplo de Uso

```hcl
module "storage_account" {
  source                   = "./modules/storage_account"
  name_prefix              = var.storage_account_name_prefix
  random_suffix_length     = var.storage_account_random_length
  location                 = module.rg.location
  resource_group_name      = module.rg.name
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_account_replication_type
  tags                     = var.tags
}
```
