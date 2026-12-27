terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.6.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "stoacc010203"
    container_name       = "conttfstate"
    key                  = "lab-vnet-vm.terraform.tfstate"
    use_azuread_auth     = true
    use_cli              = false
  }
}

provider "azurerm" {
  features {
    virtual_machine {
      delete_os_disk_on_deletion = true
    }
  }

  subscription_id = var.azure_subscription_id
  client_id       = var.azure_client_id
  client_secret   = var.azure_client_secret
  tenant_id       = var.azure_tenant_id
}
