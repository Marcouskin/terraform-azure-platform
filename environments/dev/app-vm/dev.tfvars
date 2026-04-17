# dev.tfvars — Valores de ejemplo para desarrollo.
# Opcional: descomenta y define si no quieres usar la suscripción por defecto de `az login`.
# subscription_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
# tenant_id       = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"

resource_group_name = "rg-platform-dev-vm"
location            = "westeurope"
name_prefix         = "platform"

common_tags = {
  project     = "terraform-azure-platform"
  environment = "dev"
  owner       = "platform-team"
}

vnet_address_space    = ["10.10.0.0/16"]
subnet_name           = "app"
subnet_address_prefix = "10.10.1.0/24"

# Ejemplo permisivo solo para laboratorio; acota source_address_prefix en entornos reales.
nsg_security_rules = [
  {
    name                       = "allow-ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
]

vm_size                 = "Standard_B2s"
vm_admin_username       = "azureuser"
vm_admin_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCplaceholderReemplazarConClaveRealGenerada"

vm_os_disk_storage_account_type = "Premium_LRS"

# Laboratorio: IP pública + reglas NSG de SSH desde Internet.
enable_public_ip = true
