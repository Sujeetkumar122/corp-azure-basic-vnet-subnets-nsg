module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_networks" {
  source     = "../../modules/azurerm_virtual_network"
  vnets      = var.vnets
  subnets    = var.subnets
  depends_on = [module.resource_groups]
}

module "network_security_groups" {
  source                  = "../../modules/azurerm_network_security_group"
  network_security_groups = var.network_security_groups
  subnet_associations = {
    "web-assoc" = {
      subnet_id = module.virtual_networks.subnet_ids["web"]
      nsg_key   = "web-nsg"
    }
  }
  depends_on = [module.virtual_networks]
}
