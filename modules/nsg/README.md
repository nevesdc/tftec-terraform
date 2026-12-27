# Módulo: `nsg`

Cria um Network Security Group (NSG) com regras geradas dinamicamente via bloco `dynamic "security_rule"` e realiza a associação direta com uma Subnet existente.

## Recursos Criados

* `azurerm_network_security_group.this`
* `azurerm_subnet_network_security_group_association.this`

## Inputs

| Nome | Descrição | Tipo | Default | Obrigatório |
| :--- | :--- | :--- | :--- | :---: |
| `nsg_name` | Nome do Network Security Group. | `string` | n/a | Sim |
| `location` | Região do Azure. | `string` | n/a | Sim |
| `resource_group_name` | Nome do Resource Group. | `string` | n/a | Sim |
| `subnet_id` | ID da Subnet à qual o NSG será associado. | `string` | n/a | Sim |
| `security_rules` | Lista de objetos com as regras de segurança do NSG. | `list(object({...}))` | `[]` | Não |
| `tags` | Tags aplicadas ao NSG. | `map(string)` | `{}` | Não |

### Estrutura de cada item em `security_rules`

```hcl
object({
  name                       = string
  priority                   = number
  direction                  = string
  access                     = string
  protocol                   = string
  source_port_range          = string
  destination_port_range     = string
  source_address_prefix      = string
  destination_address_prefix = string
})
```

## Outputs

| Nome | Descrição |
| :--- | :--- |
| `nsg_id` | ID do Network Security Group. |
| `nsg_name` | Nome do Network Security Group. |

## Exemplo de Uso

```hcl
module "nsg" {
  source              = "./modules/nsg"
  nsg_name            = var.nsg_name
  location            = module.rg.location
  resource_group_name = module.rg.name
  subnet_id           = module.vnet.subnet_id
  security_rules      = local.nsg_security_rules
  tags                = var.tags
}
```
