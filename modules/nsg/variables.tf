# variables.tf — Parámetros del NSG y reglas con validaciones de nombre y asociación a subred.
variable "resource_group_name" {
  description = "Grupo de recursos del NSG."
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

variable "nsg_name" {
  description = "Nombre del Network Security Group."
  type        = string

  validation {
    condition     = length(trimspace(var.nsg_name)) > 0
    error_message = "nsg_name no puede estar vacío."
  }
}

variable "subnet_id" {
  description = "Id de subred para asociar el NSG; null si solo se crea el NSG."
  type        = string
  default     = null

  validation {
    condition     = var.subnet_id == null || length(trimspace(var.subnet_id)) > 0
    error_message = "Si se define subnet_id no puede ser una cadena vacía; use null para omitir asociación."
  }
}

variable "tags" {
  description = "Etiquetas del NSG."
  type        = map(string)
  default     = {}
}

variable "security_rules" {
  description = "Lista de reglas de seguridad (objetos compatibles con azurerm NSG)."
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
      for r in var.security_rules : length(trimspace(r.name)) > 0
    ])
    error_message = "Cada security_rules.name debe ser un texto no vacío."
  }
}
