# variables.tf — Variables de app-aks con validaciones de red, prefijos, dns_prefix y SKUs de nodo.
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

variable "name_prefix" {
  description = "Prefijo de nombres (debe generar nombres DNS válidos junto con aks_dns_prefix)."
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
  description = "CIDR de la vNet (debe incluir la subred de nodos y no solaparse con service_cidr)."
  type        = list(string)

  validation {
    condition = length(var.vnet_address_space) > 0 && alltrue([
      for c in var.vnet_address_space : can(cidrhost(c, 0))
    ])
    error_message = "vnet_address_space debe ser una lista no vacía de CIDR IPv4 válidos."
  }
}

variable "aks_subnet_name" {
  description = "Nombre de la subred de nodos AKS."
  type        = string
  default     = "aks-nodes"

  validation {
    condition     = length(trimspace(var.aks_subnet_name)) > 0
    error_message = "aks_subnet_name no puede estar vacío."
  }
}

variable "aks_subnet_address_prefix" {
  description = "CIDR de la subred de nodos."
  type        = string

  validation {
    condition     = can(cidrhost(var.aks_subnet_address_prefix, 0))
    error_message = "aks_subnet_address_prefix debe ser un CIDR IPv4 válido."
  }
}

variable "aks_dns_prefix" {
  description = "Prefijo DNS único para el plano de control AKS."
  type        = string

  validation {
    condition = (
      length(var.aks_dns_prefix) >= 1 &&
      length(var.aks_dns_prefix) <= 54 &&
      can(regex("^([a-z]([a-z0-9-]{0,52}[a-z0-9])?)$", var.aks_dns_prefix))
    )
    error_message = "aks_dns_prefix debe tener 1-54 caracteres, minúsculas, dígitos o guiones internos, empezar por letra y terminar en letra o dígito si tiene más de un carácter."
  }
}

variable "kubernetes_version" {
  description = "Versión de Kubernetes (null = predeterminada del proveedor en la región)."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition = (
      var.kubernetes_version == null ||
      can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.kubernetes_version))
    )
    error_message = "kubernetes_version debe ser null o semver numérico (ej. 1.29.7)."
  }
}

variable "aks_default_node_pool_name" {
  type    = string
  default = "default"

  validation {
    condition     = length(trimspace(var.aks_default_node_pool_name)) > 0
    error_message = "aks_default_node_pool_name no puede estar vacío."
  }
}

variable "aks_node_count" {
  type    = number
  default = 1

  validation {
    condition     = var.aks_node_count >= 1 && var.aks_node_count <= 1000
    error_message = "aks_node_count debe estar entre 1 y 1000."
  }
}

variable "aks_vm_size" {
  description = "SKU de los nodos del pool por defecto."
  type        = string

  validation {
    condition = contains([
      "Standard_B2s", "Standard_B2ms", "Standard_B4ms",
      "Standard_D2s_v3", "Standard_D4s_v3",
      "Standard_D2s_v5", "Standard_D2as_v5", "Standard_D4s_v5",
      "Standard_DS2_v2", "Standard_DS3_v2", "Standard_DS4_v2",
      "Standard_E2s_v5",
      "Standard_F2s_v2",
    ], var.aks_vm_size)
    error_message = "aks_vm_size debe coincidir con la lista permitida por la plantilla y el módulo aks."
  }
}

variable "aks_os_disk_size_gb" {
  type    = number
  default = 128

  validation {
    condition     = var.aks_os_disk_size_gb >= 30 && var.aks_os_disk_size_gb <= 2048
    error_message = "aks_os_disk_size_gb debe estar entre 30 y 2048 GiB."
  }
}

variable "aks_service_cidr" {
  description = "CIDR de servicios K8s (distinto del rango de la subred de nodos)."
  type        = string

  validation {
    condition     = can(cidrhost(var.aks_service_cidr, 0))
    error_message = "aks_service_cidr debe ser un CIDR IPv4 válido."
  }
}

variable "aks_dns_service_ip" {
  description = "IP DNS dentro de aks_service_cidr."
  type        = string

  validation {
    condition     = can(regex("^(?:[0-9]{1,3}\\.){3}[0-9]{1,3}$", var.aks_dns_service_ip))
    error_message = "aks_dns_service_ip debe tener formato IPv4; la inclusión en aks_service_cidr se valida con check en main.tf."
  }
}

variable "aks_docker_bridge_cidr" {
  type    = string
  default = "172.17.0.1/16"

  validation {
    condition     = can(cidrhost(var.aks_docker_bridge_cidr, 0))
    error_message = "aks_docker_bridge_cidr debe ser un CIDR IPv4 válido."
  }
}
