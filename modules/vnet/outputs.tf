# outputs.tf — Expone identificadores de vNet y subred para otros módulos.
output "virtual_network_id" {
  description = "Id del recurso azurerm_virtual_network."
  value       = azurerm_virtual_network.this.id
}

output "virtual_network_name" {
  description = "Nombre de la red virtual."
  value       = azurerm_virtual_network.this.name
}

output "subnet_id" {
  description = "Id de la subred principal."
  value       = azurerm_subnet.this.id
}

output "subnet_name" {
  description = "Nombre de la subred principal."
  value       = azurerm_subnet.this.name
}
