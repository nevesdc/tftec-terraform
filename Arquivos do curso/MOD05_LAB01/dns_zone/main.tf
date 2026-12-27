resource "azurerm_resource_group" "rg-dns" {
  name     = "rg-tftec-module-dns"
  location = "eastus"
}

resource "azurerm_dns_zone" "dns-zone" {
  name                = "tfteclab.com.br"
  resource_group_name = azurerm_resource_group.rg-dns
}