locals {
  nsg_security_rules = [
    for rule in var.nsg_security_rules : {
      name                       = rule.name
      priority                   = rule.priority
      direction                  = rule.direction
      access                     = rule.access
      protocol                   = rule.protocol
      source_port_range          = rule.source_port_range
      destination_port_range     = rule.destination_port_range
      source_address_prefix      = rule.source_address_prefix
      destination_address_prefix = rule.destination_address_prefix != null ? rule.destination_address_prefix : "${module.linux_vm.private_ip_address}/32"
    }
  ]
}
