# Infraestrutura Azure Modular com Terraform

Projeto de laboratório desenvolvido com boas práticas de modularização no Terraform: separação total entre **código reutilizável** (`modules/`), **orquestração** (`main.tf` e `locals.tf`), **parâmetros do ambiente** (`terraform.tfvars`) e **credenciais sensíveis** (`secrets.auto.tfvars`).

## Arquitetura e Fluxo de Dependências

A raiz orquestra **7 módulos locais** utilizando exclusivamente **dependências implícitas** via referências de atributos e outputs (sem necessidade de `depends_on` manual):

1. **`module.rg`** (`./modules/resource_group`) — Cria o Resource Group e fornece `name` e `location` para os demais módulos.
2. **`module.vnet`** (`./modules/vnet`) — Cria a Virtual Network e a Subnet, expondo `subnet_id`.
3. **`module.public_ip`** (`./modules/public_ip`) — Aloca o IP Público e expõe `public_ip_id` e `ip_address`.
4. **`module.linux_vm`** (`./modules/linux_vm`) — Cria a NIC (conectada à `subnet_id` e ao `public_ip_id`) e a VM Linux, expondo `private_ip_address` (alocado via DHCP).
5. **`module.nsg`** (`./modules/nsg`) — Cria o NSG e o associa à `subnet_id`. Via `locals.tf`, qualquer regra em `nsg_security_rules` cujo `destination_address_prefix` seja `null` recebe automaticamente `"${module.linux_vm.private_ip_address}/32"`.
6. **`module.storage_account`** (`./modules/storage_account`) — Gera um sufixo aleatório persistido no state e provisiona a Storage Account no mesmo Resource Group.
7. **`module.dns_zone`** (`./modules/dns_zone`) — Provisiona uma Azure Public DNS Zone (recurso global, sem `location`) no Resource Group e expõe os servidores NS (`name_servers`) atribuídos pelo Azure.

## Estrutura de Diretórios

```text
.
├── .gitignore
├── README.md
├── providers.tf
├── variables.tf
├── locals.tf
├── main.tf
├── outputs.tf
├── terraform.tfvars              # Parâmetros do ambiente
├── secrets.auto.tfvars.example   # Modelo versionável sem credenciais reais
├── secrets.auto.tfvars           # NÃO versionar no Git (credenciais sensíveis)
└── modules/
    ├── resource_group/
    ├── vnet/
    ├── nsg/
    ├── public_ip/
    ├── linux_vm/
    ├── storage_account/
    └── dns_zone/
```

## Pré-requisitos

* Terraform CLI instalado.
* Azure CLI autenticado (`az login`) com permissão na assinatura alvo.
* Providers configurados em `providers.tf`:
  * `hashicorp/azurerm` (com `features { virtual_machine { delete_os_disk_on_deletion = true } }`)
  * `hashicorp/random` (`>= 3.6.0`)

## Como Executar

1. Crie o arquivo local de segredos a partir do modelo e preencha `vm_admin_username` e `vm_admin_password`:

```bash
cp secrets.auto.tfvars.example secrets.auto.tfvars
```

2. Inicialize, valide e aplique a infraestrutura:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -input=false -out=tfplan
terraform apply tfplan
```

*(Caso utilize `secrets.tfvars` sem o sufixo `.auto`, adicione `-var-file="secrets.tfvars"` no comando `terraform plan`.)*

3. Para consultar o comando SSH (ocultado por padrão por ser `sensitive = true`):

```bash
terraform output -raw ssh_command
```

4. Para encerrar o ambiente de laboratório e evitar custos contínuos:

```bash
terraform destroy
```

## Segurança e Controle de Versão

* As variáveis `vm_admin_username` e `vm_admin_password` e o output `ssh_command` estão marcados com `sensitive = true` para evitar exposição no terminal e em logs.
* **Importante:** `sensitive = true` **não** criptografa o `terraform.tfstate` nem o arquivo binário `tfplan`. Apague o `tfplan` após o `apply` e mantenha os arquivos abaixo bloqueados no `.gitignore`:

```gitignore
.terraform/
.terraform.lock.hcl.bak
*.tfstate
*.tfstate.*
tfplan
*.tfplan
secrets.tfvars
secrets.auto.tfvars
*.secrets.tfvars
```

*(Se o `terraform.tfvars` contiver dados que você não deseja expor em repositório público, como seu IP residencial, inclua também `*.tfvars` no `.gitignore` e versione apenas arquivos `*.tfvars.example`.)*

## Saídas da Raiz (`outputs.tf`)

| Output | Descrição | Sensível |
| :--- | :--- | :---: |
| `resource_group_name` | Nome do Resource Group provisionado | Não |
| `vnet_id` | ID da Virtual Network | Não |
| `subnet_id` | ID da Subnet | Não |
| `nsg_id` | ID do Network Security Group | Não |
| `public_ip_id` | ID do Public IP | Não |
| `public_ip_address` | Endereço IP público alocado | Não |
| `vm_id` | ID da máquina virtual Linux | Não |
| `vm_name` | Nome da máquina virtual Linux | Não |
| `vm_private_ip` | Endereço IP privado alocado na Subnet | Não |
| `ssh_command` | Comando pronto para acesso SSH à VM (ler via `terraform output -raw ssh_command`) | **Sim** |
| `storage_account_id` | ID da Storage Account | Não |
| `storage_account_name` | Nome final gerado para a Storage Account | Não |
| `storage_account_primary_blob_endpoint` | Endpoint primário de Blob Storage | Não |
| `dns_zone_id` | ID da DNS Zone pública criada | Não |
| `dns_zone_name` | Nome da DNS Zone pública criada | Não |
| `dns_zone_name_servers` | Lista de servidores NS atribuídos pelo Azure para delegação do domínio | Não |
