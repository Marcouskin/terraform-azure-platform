# main.tf — Entorno dev: provider, grupo de recursos, plantilla app-vm e IP pública opcional vía enable_public_ip.
provider "azurerm" {
  features {}

  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id
}

resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.common_tags
}

module "stack" {
  source = "../../../templates/app-vm"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  name_prefix         = "${var.name_prefix}-dev"
  tags                = merge(var.common_tags, { environment = "dev" })

  vnet_address_space    = var.vnet_address_space
  subnet_name           = var.subnet_name
  subnet_address_prefix = var.subnet_address_prefix
  nsg_security_rules    = var.nsg_security_rules

  vm_size                         = var.vm_size
  vm_admin_username               = var.vm_admin_username
  vm_admin_ssh_public_key         = var.vm_admin_ssh_public_key
  vm_os_disk_storage_account_type = var.vm_os_disk_storage_account_type
  enable_public_ip                = var.enable_public_ip
}

output "resource_group_name" {
  description = "Grupo de recursos desplegado."
  value       = azurerm_resource_group.this.name
}

output "virtual_network_id" {
  description = "Id de la vNet de la plantilla."
  value       = module.stack.virtual_network_id
}

output "virtual_machine_private_ip" {
  description = "IP privada de la VM (tras apply)."
  value       = module.stack.virtual_machine_private_ip
}

output "virtual_machine_public_ip" {
  description = "IP pública de la VM si enable_public_ip es true (tras apply)."
  value       = module.stack.virtual_machine_public_ip
}
