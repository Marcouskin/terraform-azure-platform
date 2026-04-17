# outputs.tf — Salidas del despliegue app-aks para consumo desde el entorno.
output "virtual_network_id" {
  description = "Id de la vNet de AKS."
  value       = module.vnet.virtual_network_id
}

output "aks_subnet_id" {
  description = "Subred de nodos."
  value       = module.vnet.subnet_id
}

output "cluster_id" {
  description = "Id del clúster AKS."
  value       = module.aks.cluster_id
}

output "cluster_name" {
  description = "Nombre del clúster."
  value       = module.aks.cluster_name
}
