environment = "prod"

common_tags = {
  Environment = "prod"
  ManagedBy   = "Terraform"
  Project     = "Basic-Network-Foundation"
}

resource_groups = {
  "net" = {
    name     = "rg-prod-basic-net-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "core" = {
    name                = "vnet-prod-basic-eastus2-01"
    location            = "eastus2"
    resource_group_name = "rg-prod-basic-net-eastus2-01"
    address_space       = ["10.20.0.0/16"]
  }
}

subnets = {
  "web" = {
    name                = "snet-prod-web-01"
    vnet_key            = "core"
    resource_group_name = "rg-prod-basic-net-eastus2-01"
    prefix              = "10.20.1.0/24"
  }
  "app" = {
    name                = "snet-prod-app-01"
    vnet_key            = "core"
    resource_group_name = "rg-prod-basic-net-eastus2-01"
    prefix              = "10.20.2.0/24"
  }
}

network_security_groups = {
  "web-nsg" = {
    name                = "nsg-prod-web-01"
    location            = "eastus2"
    resource_group_name = "rg-prod-basic-net-eastus2-01"
    security_rules = [
      {
        name                       = "AllowHTTPS"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}
