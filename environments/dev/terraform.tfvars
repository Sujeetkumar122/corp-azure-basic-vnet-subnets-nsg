environment = "dev"

common_tags = {
  Environment = "dev"
  ManagedBy   = "Terraform"
  Project     = "Basic-Network-Foundation"
}

resource_groups = {
  "net" = {
    name     = "rg-dev-basic-net-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "core" = {
    name                = "vnet-dev-basic-eastus2-01"
    location            = "eastus2"
    resource_group_name = "rg-dev-basic-net-eastus2-01"
    address_space       = ["10.10.0.0/16"]
  }
}

subnets = {
  "web" = {
    name                = "snet-dev-web-01"
    vnet_key            = "core"
    resource_group_name = "rg-dev-basic-net-eastus2-01"
    prefix              = "10.10.1.0/24"
  }
  "app" = {
    name                = "snet-dev-app-01"
    vnet_key            = "core"
    resource_group_name = "rg-dev-basic-net-eastus2-01"
    prefix              = "10.10.2.0/24"
  }
}

network_security_groups = {
  "web-nsg" = {
    name                = "nsg-dev-web-01"
    location            = "eastus2"
    resource_group_name = "rg-dev-basic-net-eastus2-01"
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
