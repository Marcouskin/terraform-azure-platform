# variables.tf — Configuración de la VM Linux, NIC y validaciones de SKU, nombres y almacenamiento.
variable "resource_group_name" {
  description = "Grupo de recursos."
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

variable "subnet_id" {
  description = "Subred donde se conecta la NIC."
  type        = string

  validation {
    condition     = length(trimspace(var.subnet_id)) > 0
    error_message = "subnet_id no puede estar vacío."
  }
}

variable "vm_name" {
  description = "Nombre de la máquina virtual."
  type        = string

  validation {
    condition     = length(trimspace(var.vm_name)) > 0
    error_message = "vm_name no puede estar vacío."
  }
}

variable "vm_size" {
  description = "SKU de tamaño de la VM permitida por la política del módulo."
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
    error_message = "vm_size debe ser una SKU de la lista permitida (series B, D/DS, E, F habituales para cargas de aplicación)."
  }
}

variable "admin_username" {
  description = "Usuario administrador Linux."
  type        = string

  validation {
    condition     = length(trimspace(var.admin_username)) > 0
    error_message = "admin_username no puede estar vacío."
  }
}

variable "admin_ssh_public_key" {
  description = "Clave pública SSH en formato OpenSSH."
  type        = string
  sensitive   = true

  validation {
    condition     = length(trimspace(var.admin_ssh_public_key)) > 0
    error_message = "admin_ssh_public_key no puede estar vacía."
  }
}

variable "enable_public_ip" {
  description = "Si es true, crea una IP pública Standard y la asocia a la NIC para acceso SSH desde Internet (junto a reglas NSG adecuadas)."
  type        = bool
}

variable "os_disk_storage_account_type" {
  description = "Tipo de cuenta de almacenamiento del disco SO."
  type        = string
  default     = "Premium_LRS"

  validation {
    condition = contains([
      "Premium_LRS",
      "Premium_ZRS",
      "Standard_LRS",
      "StandardSSD_LRS",
      "StandardSSD_ZRS",
    ], var.os_disk_storage_account_type)
    error_message = "os_disk_storage_account_type debe ser un tipo de disco administrado válido en Azure (LRS/ZRS según SKU)."
  }
}

variable "image_publisher" {
  type    = string
  default = "Canonical"

  validation {
    condition     = length(trimspace(var.image_publisher)) > 0
    error_message = "image_publisher no puede estar vacío."
  }
}

variable "image_offer" {
  type    = string
  default = "0001-com-ubuntu-server-jammy"

  validation {
    condition     = length(trimspace(var.image_offer)) > 0
    error_message = "image_offer no puede estar vacío."
  }
}

variable "image_sku" {
  type    = string
  default = "22_04-lts-gen2"

  validation {
    condition     = length(trimspace(var.image_sku)) > 0
    error_message = "image_sku no puede estar vacío."
  }
}

variable "image_version" {
  type    = string
  default = "latest"

  validation {
    condition     = length(trimspace(var.image_version)) > 0
    error_message = "image_version no puede estar vacío."
  }
}

variable "tags" {
  description = "Etiquetas de la VM, NIC e IP pública."
  type        = map(string)
  default     = {}
}
