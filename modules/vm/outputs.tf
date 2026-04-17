# outputs.tf — Identificadores de la VM, NIC e IP pública opcional (salida tras apply).
output "virtual_machine_id" {
  description = "Id de la VM Linux."
  value       = azurerm_linux_virtual_machine.this.id
}

output "virtual_machine_name" {
  description = "Nombre de la VM."
  value       = azurerm_linux_virtual_machine.this.name
}

output "network_interface_id" {
  description = "Id de la NIC principal."
  value       = azurerm_network_interface.this.id
}

output "private_ip_address" {
  description = "IP privada asignada a la NIC (tras apply)."
  value       = azurerm_network_interface.this.private_ip_address
}

output "public_ip_address_id" {
  description = "Id de la IP pública si existe; null si enable_public_ip es false."
  value       = length(azurerm_public_ip.this) > 0 ? azurerm_public_ip.this[0].id : null
}

output "public_ip_address" {
  description = "Dirección IP pública asignada (tras apply); null si no hay IP pública."
  value       = length(azurerm_public_ip.this) > 0 ? azurerm_public_ip.this[0].ip_address : null
}
