# main.tf — Orquesta vNet y AKS (Azure CNI); comprueba que la IP DNS de servicios caiga dentro del service_cidr.
check "aks_dns_service_ip_in_service_cidr" {
  assert {
    condition     = cidrcontains(var.aks_service_cidr, var.aks_dns_service_ip)
    error_message = "aks_dns_service_ip debe ser una dirección IPv4 incluida en aks_service_cidr."
  }
}

module "vnet" {
  source = "../../modules/vnet"

  resource_group_name   = var.resource_group_name
  location              = var.location
  vnet_name             = "${var.name_prefix}-vnet"
  address_space         = var.vnet_address_space
  subnet_name           = var.aks_subnet_name
  subnet_address_prefix = var.aks_subnet_address_prefix
  tags                  = var.tags
}

module "aks" {
  source = "../../modules/aks"

  resource_group_name    = var.resource_group_name
  location               = var.location
  cluster_name           = "${var.name_prefix}-aks"
  dns_prefix             = var.aks_dns_prefix
  kubernetes_version     = var.kubernetes_version
  node_count             = var.aks_node_count
  vm_size                = var.aks_vm_size
  os_disk_size_gb        = var.aks_os_disk_size_gb
  vnet_subnet_id         = module.vnet.subnet_id
  service_cidr           = var.aks_service_cidr
  dns_service_ip         = var.aks_dns_service_ip
  docker_bridge_cidr     = var.aks_docker_bridge_cidr
  default_node_pool_name = var.aks_default_node_pool_name
  tags                   = var.tags

  depends_on = [module.vnet]
}
