# main.tf — Orquesta vNet, NSG en subred y VM Linux; IP pública opcional y comprobaciones de coherencia NSG/SSH.
check "ssh_internet_requires_public_ip" {
  assert {
    condition = (
      var.enable_public_ip ||
      !anytrue([
        for r in var.nsg_security_rules :
        r.direction == "Inbound" &&
        r.access == "Allow" &&
        lower(r.protocol) == "tcp" &&
        (r.destination_port_range == "22" || r.destination_port_range == "*") &&
        r.source_address_prefix == "*"
      ])
    )
    error_message = "Con enable_public_ip = false no definas reglas NSG de SSH (puerto 22 o *) con origen Internet ('*'); usa bastión, origen VirtualNetwork o activa enable_public_ip."
  }
}

module "vnet" {
  source = "../../modules/vnet"

  resource_group_name   = var.resource_group_name
  location              = var.location
  vnet_name             = "${var.name_prefix}-vnet"
  address_space         = var.vnet_address_space
  subnet_name           = var.subnet_name
  subnet_address_prefix = var.subnet_address_prefix
  tags                  = var.tags
}

module "nsg" {
  source = "../../modules/nsg"

  resource_group_name = var.resource_group_name
  location            = var.location
  nsg_name            = "${var.name_prefix}-nsg"
  subnet_id           = module.vnet.subnet_id
  tags                = var.tags
  security_rules      = var.nsg_security_rules
}

module "vm" {
  source = "../../modules/vm"

  resource_group_name          = var.resource_group_name
  location                     = var.location
  subnet_id                    = module.vnet.subnet_id
  vm_name                      = "${var.name_prefix}-vm"
  vm_size                      = var.vm_size
  admin_username               = var.vm_admin_username
  admin_ssh_public_key         = var.vm_admin_ssh_public_key
  enable_public_ip             = var.enable_public_ip
  tags                         = var.tags
  os_disk_storage_account_type = var.vm_os_disk_storage_account_type

  depends_on = [module.nsg]
}
