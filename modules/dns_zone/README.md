# Módulo: `dns_zone`

Provisiona uma Azure Public DNS Zone reutilizável e exporta seu ID, nome e a lista de servidores autoritativos (`name_servers`) atribuídos pelo Azure.

## Recursos Criados

* `azurerm_dns_zone.this`

## Inputs

| Nome | Descrição | Tipo | Default | Obrigatório |
| :--- | :--- | :--- | :--- | :---: |
| `zone_name` | Nome da zona DNS pública (ex.: `dominio.com.br`). | `string` | n/a | Sim |
| `resource_group_name` | Nome do Resource Group onde a DNS Zone será criada. | `string` | n/a | Sim |
| `tags` | Tags aplicadas à DNS Zone. | `map(string)` | `{}` | Não |

### Validações e Observações Operacionais

* **Validação de domínio:** `zone_name` é validado por regex (`^[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+$`), exigindo um formato de domínio válido sem protocolo (`http://`) ou espaços.
* **Recurso global:** A Azure DNS Zone não pertence a uma região específica, portanto este módulo **não** recebe a variável `location`.
* **Escopo público vs. privado:** Este módulo cria uma zona **pública** (`azurerm_dns_zone`). Para resolução estritamente interna vinculada a uma VNet, utilize um módulo separado com `azurerm_private_dns_zone`.
* **Delegação e estabilidade dos Name Servers:** A criação da zona no Azure não altera a resolução pública real do domínio até que os 4 servidores retornados em `name_servers` sejam configurados no registrador do domínio. Em ambientes produtivos já delegados, evite destruir e recriar a zona (pois o Azure atribui novos servidores NS a cada criação).

## Outputs

| Nome | Descrição |
| :--- | :--- |
| `dns_zone_id` | ID da DNS Zone criada. |
| `dns_zone_name` | Nome da DNS Zone criada. |
| `name_servers` | Lista de servidores NS atribuídos pelo Azure para delegação do domínio. |

## Exemplo de Uso

```hcl
module "dns_zone" {
  source              = "./modules/dns_zone"
  zone_name           = var.dns_zone_name
  resource_group_name = module.rg.name
  tags                = var.tags
}
```
