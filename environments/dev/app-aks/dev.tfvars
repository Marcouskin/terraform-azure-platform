# dev.tfvars — Ejemplo dev para AKS (dns_prefix único antes de apply).
# subscription_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
# tenant_id       = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"

resource_group_name = "rg-platform-dev-aks"
location            = "eastus"
name_prefix         = "platform"

common_tags = {
  project     = "terraform-azure-platform"
  environment = "dev"
  owner       = "platform-team"
}

vnet_address_space        = ["10.20.0.0/16"]
aks_subnet_name           = "aks-nodes"
aks_subnet_address_prefix = "10.20.1.0/24"

# Debe ser único en la región; cambiar el valor antes de apply.
aks_dns_prefix = "changeme1234"

# Opcional: fijar una versión concreta, por ejemplo "1.29.7", o dejar null en variables.
kubernetes_version = "x.x.x"

aks_node_count = 1
aks_vm_size    = "Standard_B2s"

aks_service_cidr   = "10.20.128.0/20"
aks_dns_service_ip = "10.20.128.10"

