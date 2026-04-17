# prod.tfvars — Ejemplo producción: acotar orígenes en NSG y usar SKUs acordes a política.
# subscription_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
# tenant_id       = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"

resource_group_name = "rg-platform-prod-vm"
location            = "westeurope"
name_prefix         = "platform"

common_tags = {
  project     = "terraform-azure-platform"
  environment = "prod"
  owner       = "platform-team"
}

vnet_address_space    = ["10.30.0.0/16"]
subnet_name           = "app"
subnet_address_prefix = "10.30.1.0/24"

# VM sin IP pública: SSH solo desde la propia red virtual (bastión, jumpbox o conectividad interna).
nsg_security_rules = [
  {
    name                       = "allow-ssh-from-vnet"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "VirtualNetwork"
    destination_address_prefix = "*"
  }
]

vm_size                 = "Standard_D2s_v5"
vm_admin_username       = "azureuser"
vm_admin_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCplaceholderReemplazarConClaveRealGenerada"

vm_os_disk_storage_account_type = "Premium_LRS"

enable_public_ip = false
