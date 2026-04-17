# main.tf — Entorno prod: provider, grupo de recursos e invocación de la plantilla app-aks.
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
  source = "../../../templates/app-aks"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  name_prefix         = "${var.name_prefix}-prod"
  tags                = merge(var.common_tags, { environment = "prod" })

  vnet_address_space         = var.vnet_address_space
  aks_subnet_name            = var.aks_subnet_name
  aks_subnet_address_prefix  = var.aks_subnet_address_prefix
  aks_dns_prefix             = var.aks_dns_prefix
  kubernetes_version         = var.kubernetes_version
  aks_default_node_pool_name = var.aks_default_node_pool_name
  aks_node_count             = var.aks_node_count
  aks_vm_size                = var.aks_vm_size
  aks_os_disk_size_gb        = var.aks_os_disk_size_gb
  aks_service_cidr           = var.aks_service_cidr
  aks_dns_service_ip         = var.aks_dns_service_ip
  aks_docker_bridge_cidr     = var.aks_docker_bridge_cidr
}

output "resource_group_name" {
  description = "Grupo de recursos desplegado."
  value       = azurerm_resource_group.this.name
}

output "cluster_name" {
  description = "Nombre del clúster AKS."
  value       = module.stack.cluster_name
}

output "cluster_id" {
  description = "Id del recurso AKS."
  value       = module.stack.cluster_id
}
