# outputs.tf — Id del NSG para asociaciones o referencias desde otros recursos.
output "network_security_group_id" {
  description = "Id del NSG creado."
  value       = azurerm_network_security_group.this.id
}

output "network_security_group_name" {
  description = "Nombre del NSG."
  value       = azurerm_network_security_group.this.name
}
