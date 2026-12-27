module "rg" {
  source   = "./modules/resource_group"
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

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

module "public_ip" {
  source              = "./modules/public_ip"
  pip_name            = var.public_ip_name
  location            = module.rg.location
  resource_group_name = module.rg.name
  allocation_method   = var.public_ip_allocation_method
  sku                 = var.public_ip_sku
  tags                = var.tags
}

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

module "nsg" {
  source              = "./modules/nsg"
  nsg_name            = var.nsg_name
  location            = module.rg.location
  resource_group_name = module.rg.name
  subnet_id           = module.vnet.subnet_id
  security_rules      = local.nsg_security_rules
  tags                = var.tags
}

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

module "dns_zone" {
  source              = "./modules/dns_zone"
  zone_name           = var.dns_zone_name
  resource_group_name = module.rg.name
  tags                = var.tags
}
