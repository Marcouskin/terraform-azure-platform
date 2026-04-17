# outputs.tf — Salidas de la pila app-vm, incluyendo IP pública opcional de la VM.
output "virtual_network_id" {
  description = "Id de la vNet."
  value       = module.vnet.virtual_network_id
}

output "subnet_id" {
  description = "Id de la subred de aplicación."
  value       = module.vnet.subnet_id
}

output "network_security_group_id" {
  description = "Id del NSG asociado a la subred."
  value       = module.nsg.network_security_group_id
}

output "virtual_machine_id" {
  description = "Id de la VM."
  value       = module.vm.virtual_machine_id
}

output "virtual_machine_private_ip" {
  description = "IP privada de la VM (tras apply)."
  value       = module.vm.private_ip_address
}

output "virtual_machine_public_ip" {
  description = "IP pública de la VM si enable_public_ip es true; null en caso contrario (tras apply)."
  value       = module.vm.public_ip_address
}
