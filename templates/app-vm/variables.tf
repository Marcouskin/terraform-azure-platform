# variables.tf — Variables de la plantilla app-vm con validaciones de red, prefijos, SKU y modo de acceso.
variable "resource_group_name" {
  description = "Grupo de recursos donde se despliegan vNet, NSG y VM."
  type        = string

  validation {
    condition     = length(trimspace(var.resource_group_name)) > 0
    error_message = "resource_group_name no puede estar vacío."
  }
}

variable "location" {
  description = "Región de Azure."
  type        = string

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "location no puede estar vacía."
  }
}

variable "name_prefix" {
  description = "Prefijo para nombres de recursos derivados."
  type        = string

  validation {
    condition     = length(trimspace(var.name_prefix)) > 0
    error_message = "name_prefix no puede estar vacío."
  }
}

variable "tags" {
  description = "Etiquetas comunes."
  type        = map(string)
  default     = {}
}

variable "vnet_address_space" {
  description = "Espacio de direcciones de la vNet."
  type        = list(string)

  validation {
    condition = length(var.vnet_address_space) > 0 && alltrue([
      for c in var.vnet_address_space : can(cidrhost(c, 0))
    ])
    error_message = "vnet_address_space debe ser una lista no vacía de CIDR IPv4 válidos."
  }
}

variable "subnet_name" {
  description = "Nombre lógico de la subred de aplicación."
  type        = string
  default     = "app"

  validation {
    condition     = length(trimspace(var.subnet_name)) > 0
    error_message = "subnet_name no puede estar vacío."
  }
}

variable "subnet_address_prefix" {
  description = "CIDR de la subred donde reside la VM."
  type        = string

  validation {
    condition     = can(cidrhost(var.subnet_address_prefix, 0))
    error_message = "subnet_address_prefix debe ser un CIDR IPv4 válido."
  }
}

variable "nsg_security_rules" {
  description = "Reglas del NSG (mismo esquema que el módulo nsg)."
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
  default = []

  validation {
    condition = alltrue([
      for r in var.nsg_security_rules : length(trimspace(r.name)) > 0
    ])
    error_message = "Cada regla NSG debe tener name no vacío."
  }
}

variable "vm_size" {
  description = "SKU de la VM (lista alineada con modules/vm)."
  type        = string

  validation {
    condition = contains([
      "Standard_B1s", "Standard_B1ms",
      "Standard_B2s", "Standard_B2ms", "Standard_B4ms",
      "Standard_D2s_v3", "Standard_D4s_v3",
      "Standard_D2s_v5", "Standard_D2as_v5", "Standard_D4s_v5",
      "Standard_DS2_v2", "Standard_DS3_v2", "Standard_DS4_v2",
      "Standard_E2s_v5",
      "Standard_F2s_v2",
    ], var.vm_size)
    error_message = "vm_size debe coincidir con la lista permitida por la plantilla y el módulo vm."
  }
}

variable "vm_admin_username" {
  description = "Usuario administrador de la VM Linux."
  type        = string

  validation {
    condition     = length(trimspace(var.vm_admin_username)) > 0
    error_message = "vm_admin_username no puede estar vacío."
  }
}

variable "vm_admin_ssh_public_key" {
  description = "Clave pública SSH."
  type        = string
  sensitive   = true

  validation {
    condition     = length(trimspace(var.vm_admin_ssh_public_key)) > 0
    error_message = "vm_admin_ssh_public_key no puede estar vacía."
  }
}

variable "vm_os_disk_storage_account_type" {
  description = "Tipo de almacenamiento del disco de la VM."
  type        = string
  default     = "Premium_LRS"

  validation {
    condition = contains([
      "Premium_LRS",
      "Premium_ZRS",
      "Standard_LRS",
      "StandardSSD_LRS",
      "StandardSSD_ZRS",
    ], var.vm_os_disk_storage_account_type)
    error_message = "vm_os_disk_storage_account_type debe ser un tipo de disco administrado válido."
  }
}

variable "enable_public_ip" {
  description = "Si es true, el módulo vm crea IP pública Standard en la NIC; si es false la VM queda solo con conectividad privada."
  type        = bool
  default     = false
}
