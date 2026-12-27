# Módulo: `resource_group`

Cria um Azure Resource Group reutilizável e exporta seus atributos principais (`name`, `location` e `id`) para consumo por outros módulos, estabelecendo dependências implícitas.

## Recursos Criados

* `azurerm_resource_group.this`

## Inputs

| Nome | Descrição | Tipo | Default | Obrigatório |
| :--- | :--- | :--- | :--- | :---: |
| `name` | Nome do Resource Group. | `string` | n/a | Sim |
| `location` | Região do Azure onde o Resource Group será criado. | `string` | n/a | Sim |
| `tags` | Tags aplicadas ao recurso. | `map(string)` | `{}` | Não |

## Outputs

| Nome | Descrição |
| :--- | :--- |
| `name` | Nome do Resource Group criado. |
| `location` | Região do Resource Group criado. |
| `id` | ID do Resource Group criado. |

## Exemplo de Uso

```hcl
module "rg" {
  source   = "./modules/resource_group"
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}
```
