# variables.tf — Entradas del módulo de red virtual y subred con validaciones de CIDR y nombres.
variable "resource_group_name" {
  description = "Nombre del grupo de recursos donde se despliega la vNet."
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

variable "vnet_name" {
  description = "Nombre de la red virtual."
  type        = string

  validation {
    condition     = length(trimspace(var.vnet_name)) > 0
    error_message = "vnet_name no puede estar vacío."
  }
}

variable "address_space" {
  description = "Espacio de direcciones de la vNet (lista de CIDR)."
  type        = list(string)

  validation {
    condition = length(var.address_space) > 0 && alltrue([
      for c in var.address_space : can(cidrhost(c, 0))
    ])
    error_message = "address_space debe ser una lista no vacía y cada elemento un CIDR IPv4 válido."
  }
}

variable "subnet_name" {
  description = "Nombre de la subred principal."
  type        = string

  validation {
    condition     = length(trimspace(var.subnet_name)) > 0
    error_message = "subnet_name no puede estar vacío."
  }
}

variable "subnet_address_prefix" {
  description = "Prefijo CIDR de la subred principal (debe caber dentro de address_space)."
  type        = string

  validation {
    condition     = can(cidrhost(var.subnet_address_prefix, 0))
    error_message = "subnet_address_prefix debe ser un CIDR IPv4 válido."
  }
}

variable "tags" {
  description = "Etiquetas aplicadas a la vNet."
  type        = map(string)
  default     = {}
}
