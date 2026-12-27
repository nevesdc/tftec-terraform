# Módulo: `vnet`

Provisiona uma Azure Virtual Network (VNet) com uma Subnet associada.

## Recursos Criados

* `azurerm_virtual_network.this`
* `azurerm_subnet.this`

## Inputs

| Nome | Descrição | Tipo | Default | Obrigatório |
| :--- | :--- | :--- | :--- | :---: |
| `vnet_name` | Nome da Virtual Network. | `string` | n/a | Sim |
| `address_space` | Lista de blocos CIDR da Virtual Network. | `list(string)` | n/a | Sim |
| `location` | Região do Azure. | `string` | n/a | Sim |
| `resource_group_name` | Nome do Resource Group. | `string` | n/a | Sim |
| `subnet_name` | Nome da Subnet. | `string` | n/a | Sim |
| `subnet_address_prefixes` | Lista de prefixos CIDR da Subnet. | `list(string)` | n/a | Sim |
| `tags` | Tags aplicadas à VNet. | `map(string)` | `{}` | Não |

## Outputs

| Nome | Descrição |
| :--- | :--- |
| `vnet_id` | ID da Virtual Network. |
| `vnet_name` | Nome da Virtual Network. |
| `subnet_id` | ID da Subnet criada. |
| `subnet_name` | Nome da Subnet criada. |

## Exemplo de Uso

```hcl
module "vnet" {
  source                  = "./modules/vnet"
  vnet_name               = var.vnet_name
  address_space           = var.vnet_address_space
  location                = module.rg.location
  resource_group_name     = module.rg.name
  subnet_name             = var.subnet_name
  subnet_address_prefixes = var.subnet_address_prefixes
  tags                    = var.tags
}
```
