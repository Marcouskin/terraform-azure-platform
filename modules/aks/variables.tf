# variables.tf — Parámetros del clúster AKS y del pool de nodos con validaciones de nombres, CIDR y SKUs.
variable "resource_group_name" {
  description = "Grupo de recursos del clúster."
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

variable "cluster_name" {
  description = "Nombre del recurso AKS."
  type        = string

  validation {
    condition     = length(trimspace(var.cluster_name)) > 0
    error_message = "cluster_name no puede estar vacío."
  }
}

variable "dns_prefix" {
  description = "Prefijo DNS para el API server (debe ser único a nivel DNS)."
  type        = string

  validation {
    condition = (
      length(var.dns_prefix) >= 1 &&
      length(var.dns_prefix) <= 54 &&
      can(regex("^([a-z]([a-z0-9-]{0,52}[a-z0-9])?)$", var.dns_prefix))
    )
    error_message = "dns_prefix debe tener 1-54 caracteres, solo letras minúsculas, dígitos o guiones internos, empezar por letra y (si tiene más de un carácter) terminar en letra o dígito."
  }
}

variable "kubernetes_version" {
  description = "Versión de Kubernetes; null omite el atributo y Azure elige una compatible."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition = (
      var.kubernetes_version == null ||
      can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.kubernetes_version))
    )
    error_message = "kubernetes_version debe ser null o un semver numérico (ej. 1.29.7)."
  }
}

variable "default_node_pool_name" {
  description = "Nombre del node pool por defecto."
  type        = string
  default     = "default"

  validation {
    condition     = length(trimspace(var.default_node_pool_name)) > 0
    error_message = "default_node_pool_name no puede estar vacío."
  }
}

variable "node_count" {
  description = "Número de nodos en el pool por defecto."
  type        = number
  default     = 1

  validation {
    condition     = var.node_count >= 1 && var.node_count <= 1000
    error_message = "node_count debe estar entre 1 y 1000."
  }
}

variable "vm_size" {
  description = "SKU de los nodos permitida por la política del módulo."
  type        = string

  validation {
    condition = contains([
      "Standard_B2s", "Standard_B2ms", "Standard_B4ms",
      "Standard_D2s_v3", "Standard_D4s_v3",
      "Standard_D2s_v5", "Standard_D2as_v5", "Standard_D4s_v5",
      "Standard_DS2_v2", "Standard_DS3_v2", "Standard_DS4_v2",
      "Standard_E2s_v5",
      "Standard_F2s_v2",
    ], var.vm_size)
    error_message = "vm_size debe ser una SKU de la lista permitida para pools de nodos AKS."
  }
}

variable "os_disk_size_gb" {
  description = "Tamaño del disco SO de los nodos en GiB."
  type        = number
  default     = 128

  validation {
    condition     = var.os_disk_size_gb >= 30 && var.os_disk_size_gb <= 2048
    error_message = "os_disk_size_gb debe estar entre 30 y 2048 GiB."
  }
}

variable "vnet_subnet_id" {
  description = "Subred para los nodos (Azure CNI)."
  type        = string

  validation {
    condition     = length(trimspace(var.vnet_subnet_id)) > 0
    error_message = "vnet_subnet_id no puede estar vacío."
  }
}

variable "service_cidr" {
  description = "CIDR de servicios Kubernetes (no debe solaparse con la vNet de nodos)."
  type        = string

  validation {
    condition     = can(cidrhost(var.service_cidr, 0))
    error_message = "service_cidr debe ser un CIDR IPv4 válido."
  }
}

variable "dns_service_ip" {
  description = "IP del servicio DNS de Kubernetes dentro de service_cidr."
  type        = string

  validation {
    condition     = can(regex("^(?:[0-9]{1,3}\\.){3}[0-9]{1,3}$", var.dns_service_ip))
    error_message = "dns_service_ip debe tener formato IPv4 (la coherencia con service_cidr se valida con check en la plantilla)."
  }
}

variable "docker_bridge_cidr" {
  description = "CIDR del bridge docker (requerido por el provider en muchos despliegues Azure CNI)."
  type        = string
  default     = "172.17.0.1/16"

  validation {
    condition     = can(cidrhost(var.docker_bridge_cidr, 0))
    error_message = "docker_bridge_cidr debe ser un CIDR IPv4 válido."
  }
}

variable "tags" {
  description = "Etiquetas del clúster."
  type        = map(string)
  default     = {}
}
