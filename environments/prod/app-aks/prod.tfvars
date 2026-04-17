# prod.tfvars — Ejemplo producción AKS (dns_prefix único, más nodos y SKUs acordes).
# subscription_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
# tenant_id       = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"

resource_group_name = "rg-platform-prod-aks"
location            = "westeurope"
name_prefix         = "platform"

common_tags = {
  project     = "terraform-azure-platform"
  environment = "prod"
  owner       = "platform-team"
}

vnet_address_space        = ["10.40.0.0/16"]
aks_subnet_name           = "aks-nodes"
aks_subnet_address_prefix = "10.40.1.0/24"

aks_dns_prefix = "platformprodaks001"

kubernetes_version = null

aks_node_count = 2
aks_vm_size    = "Standard_DS3_v2"

aks_service_cidr   = "10.40.128.0/20"
aks_dns_service_ip = "10.40.128.10"

aks_docker_bridge_cidr = "172.17.0.1/16"
