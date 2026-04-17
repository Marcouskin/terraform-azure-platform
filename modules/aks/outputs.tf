# outputs.tf — Identificador del clúster y nombre para integraciones posteriores.
output "cluster_id" {
  description = "Id del recurso AKS."
  value       = azurerm_kubernetes_cluster.this.id
}

output "cluster_name" {
  description = "Nombre del clúster."
  value       = azurerm_kubernetes_cluster.this.name
}

output "kube_config_host" {
  description = "FQDN del API server (útil para comprobar conectividad)."
  value       = azurerm_kubernetes_cluster.this.kube_config[0].host
  sensitive   = true
}
