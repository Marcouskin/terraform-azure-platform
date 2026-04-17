# variables.tf — Variables del entorno dev/app-aks alineadas con templates/app-aks.
variable "subscription_id" {
  description = "Id de suscripción; null usa la predeterminada de Azure CLI."
  type        = string
  default     = null
  nullable    = true
}

variable "tenant_id" {
  description = "Id del tenant; null suele inferirse desde Azure CLI."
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
  description = "Prefijo base de nombres (sufijo -dev en la plantilla)."
  type        = string
}

variable "common_tags" {
  description = "Etiquetas comunes."
  type        = map(string)
  default     = {}
}

variable "vnet_address_space" {
  description = "CIDR de la vNet (no debe solaparse con aks_service_cidr)."
  type        = list(string)
}

variable "aks_subnet_name" {
  description = "Nombre de la subred de nodos."
  type        = string
}

variable "aks_subnet_address_prefix" {
  description = "CIDR de la subred de nodos AKS."
  type        = string
}

variable "aks_dns_prefix" {
  description = "Prefijo DNS único para el API server de AKS en esta suscripción/región."
  type        = string
}

variable "kubernetes_version" {
  description = "Versión de Kubernetes; null deja que Azure elija una compatible."
  type        = string
  default     = null
  nullable    = true
}

variable "aks_default_node_pool_name" {
  type    = string
  default = "default"
}

variable "aks_node_count" {
  type    = number
  default = 1
}

variable "aks_vm_size" {
  description = "SKU de los nodos."
  type        = string
}

variable "aks_os_disk_size_gb" {
  type    = number
  default = 128
}

variable "aks_service_cidr" {
  description = "Rango de servicios del clúster."
  type        = string
}

variable "aks_dns_service_ip" {
  description = "IP DNS dentro de aks_service_cidr."
  type        = string
}

variable "aks_docker_bridge_cidr" {
  type    = string
  default = "172.17.0.1/16"
}
