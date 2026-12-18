output "vnet_ids" {
  description = "Provisioned VNet IDs"
  value       = module.virtual_networks.vnet_ids
}

output "subnet_ids" {
  description = "Provisioned Subnet IDs"
  value       = module.virtual_networks.subnet_ids
}

output "nsg_ids" {
  description = "Provisioned NSG IDs"
  value       = module.network_security_groups.nsg_ids
}
