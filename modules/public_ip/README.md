# Módulo: `public_ip`

Provisiona um Azure Public IP Address com valores padrão modernos (`Standard` e `Static`), pronto para associação a interfaces de rede (NICs), Load Balancers ou Gateways.

## Recursos Criados

* `azurerm_public_ip.this`

## Inputs

| Nome | Descrição | Tipo | Default | Obrigatório |
| :--- | :--- | :--- | :--- | :---: |
| `pip_name` | Nome do Public IP. | `string` | n/a | Sim |
| `location` | Região do Azure. | `string` | n/a | Sim |
| `resource_group_name` | Nome do Resource Group. | `string` | n/a | Sim |
| `allocation_method` | Método de alocação do IP (`Static` ou `Dynamic`). | `string` | `"Static"` | Não |
| `sku` | SKU do Public IP (`Standard` recomendado). | `string` | `"Standard"` | Não |
| `tags` | Tags aplicadas ao Public IP. | `map(string)` | `{}` | Não |

> **Nota:** No Azure, o SKU `Standard` exige obrigatoriamente `allocation_method = "Static"`.

## Outputs

| Nome | Descrição |
| :--- | :--- |
| `public_ip_id` | ID do Public IP. |
| `ip_address` | Endereço IP público alocado. |

## Exemplo de Uso

```hcl
module "public_ip" {
  source              = "./modules/public_ip"
  pip_name            = var.public_ip_name
  location            = module.rg.location
  resource_group_name = module.rg.name
  allocation_method   = var.public_ip_allocation_method
  sku                 = var.public_ip_sku
  tags                = var.tags
}
```
