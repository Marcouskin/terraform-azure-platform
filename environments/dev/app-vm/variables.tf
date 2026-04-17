# variables.tf — Variables del entorno dev/app-vm (incluye enable_public_ip propagado a la plantilla).
variable "subscription_id" {
  description = "Id de suscripción; null o sin definir usa la predeterminada de Azure CLI."
  type        = string
  default     = null
  nullable    = true
}

variable "tenant_id" {
  description = "Id del tenant; null o sin definir suele inferirse desde Azure CLI."
  type        = string
  default     = null
  nullable    = true
}

variable "resource_group_name" {
  description = "Nombre del grupo de recursos a crear."
  type        = string
}

variable "location" {
  description = "Región de despliegue."
  type        = string
}

variable "name_prefix" {
  description = "Prefijo base de nombres (se añade sufijo -dev en la plantilla)."
  type        = string
}

variable "common_tags" {
  description = "Etiquetas aplicadas al grupo de recursos y propagadas a la plantilla."
  type        = map(string)
  default     = {}
}

variable "vnet_address_space" {
  description = "Espacio de direcciones de la red virtual."
  type        = list(string)
}

variable "subnet_name" {
  description = "Nombre de la subred de aplicación."
  type        = string
}

variable "subnet_address_prefix" {
  description = "CIDR de la subred."
  type        = string
}

variable "nsg_security_rules" {
  description = "Reglas del NSG (misma forma que en templates/app-vm)."
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}

variable "vm_size" {
  description = "SKU de la VM Linux."
  type        = string
}

variable "vm_admin_username" {
  description = "Usuario administrador de la VM."
  type        = string
}

variable "vm_admin_ssh_public_key" {
  description = "Clave pública SSH (sustituir por una clave real antes de apply)."
  type        = string
  sensitive   = true
}

variable "vm_os_disk_storage_account_type" {
  description = "Tipo de almacenamiento del disco de sistema."
  type        = string
  default     = "Premium_LRS"
}

variable "enable_public_ip" {
  description = "Expone la VM con IP pública Standard y coherencia con reglas NSG de SSH desde Internet."
  type        = bool
  default     = false
}
