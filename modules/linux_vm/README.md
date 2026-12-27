# Módulo: `linux_vm`

Provisiona uma Interface de Rede (NIC) e uma Máquina Virtual Linux usando o recurso moderno `azurerm_linux_virtual_machine`. Suporta autenticação por chave SSH (padrão seguro) ou por senha (para laboratórios), associação opcional a um Public IP e mascaramento de credenciais com `sensitive = true`.

## Recursos Criados

* `azurerm_network_interface.this`
* `azurerm_linux_virtual_machine.this`

## Inputs

| Nome | Descrição | Tipo | Default | Obrigatório | Sensível |
| :--- | :--- | :--- | :--- | :---: | :---: |
| `vm_name` | Nome da máquina virtual Linux. | `string` | n/a | Sim | Não |
| `nic_name` | Nome da interface de rede (NIC) da VM. | `string` | n/a | Sim | Não |
| `ip_configuration_name` | Nome da configuração de IP na NIC. | `string` | `"internal"` | Não | Não |
| `location` | Região do Azure. | `string` | n/a | Sim | Não |
| `resource_group_name` | Nome do Resource Group. | `string` | n/a | Sim | Não |
| `subnet_id` | ID da Subnet onde a NIC será conectada. | `string` | n/a | Sim | Não |
| `public_ip_id` | ID do Public IP opcional associado à NIC. | `string` | `null` | Não | Não |
| `private_ip_address_allocation` | Alocação do IP interno (`Dynamic` para DHCP ou `Static`). | `string` | `"Dynamic"` | Não | Não |
| `vm_size` | SKU de tamanho da VM no Azure. | `string` | n/a | Sim | Não |
| `admin_username` | Usuário administrador da VM. | `string` | n/a | Sim | **Sim** |
| `admin_password` | Senha do administrador (necessária se `disable_password_authentication = false`). | `string` | `null` | Não | **Sim** |
| `disable_password_authentication` | Desabilita login por senha (`true` recomendado em produção). | `bool` | `true` | Não | Não |
| `admin_ssh_public_key` | Chave pública SSH (obrigatória quando `disable_password_authentication = true`). | `string` | `null` | Não | Não |
| `os_disk` | Configurações do disco do SO (`name`, `caching`, `storage_account_type`). | `object({...})` | n/a | Sim | Não |
| `source_image_reference` | Imagem do Marketplace (`publisher`, `offer`, `sku`, `version`). | `object({...})` | n/a | Sim | Não |
| `tags` | Tags aplicadas à NIC e à VM. | `map(string)` | `{}` | Não | Não |

### Observações Operacionais

* **Exclusão do disco do SO:** Gerenciada pelo bloco `features { virtual_machine { delete_os_disk_on_deletion = true } }` no `provider "azurerm"`.
* **Propagação de sensibilidade:** Como `admin_username` e `admin_password` são marcados com `sensitive = true`, qualquer `output` na raiz que os referencie também precisa declarar `sensitive = true`.
* **IP privado dinâmico + NSG:** Se o IP privado retornado em `private_ip_address` for usado em regras de NSG, desalocar a VM pode alterar o IP e exigir novo `terraform apply` (ou mudança para `Static`).

## Outputs

| Nome | Descrição | Sensível |
| :--- | :--- | :---: |
| `vm_id` | ID da máquina virtual. | Não |
| `vm_name` | Nome da máquina virtual. | Não |
| `nic_id` | ID da interface de rede da VM. | Não |
| `private_ip_address` | Endereço IP privado alocado na Subnet. | Não |
| `public_ip_address` | Endereço IP público associado à VM. | Não |
| `admin_username` *(manter apenas se adotou a Opção 2)* | Usuário administrador configurado na VM. | **Sim** |

## Exemplo de Uso

```hcl
module "linux_vm" {
  source                          = "./modules/linux_vm"
  vm_name                         = var.vm_name
  nic_name                        = var.vm_nic_name
  location                        = module.rg.location
  resource_group_name             = module.rg.name
  subnet_id                       = module.vnet.subnet_id
  public_ip_id                    = module.public_ip.public_ip_id
  private_ip_address_allocation   = var.vm_private_ip_allocation
  vm_size                         = var.vm_size
  admin_username                  = var.vm_admin_username
  admin_password                  = var.vm_admin_password
  disable_password_authentication = var.vm_disable_password_authentication
  admin_ssh_public_key            = var.vm_admin_ssh_public_key
  os_disk                         = var.vm_os_disk
  source_image_reference          = var.vm_source_image_reference
  tags                            = var.tags
}
```
