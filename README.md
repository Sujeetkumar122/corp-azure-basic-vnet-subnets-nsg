# Corporate Azure Basic VNet, Subnets & NSG Foundation

## Overview
Foundational modular Terraform repository provisioning **Azure Virtual Networks (VNets)**, **Multi-Tier Subnets**, and **Network Security Groups (NSGs)** with dynamic `security_rule` blocks and subnet associations.

## Directory Structure
Zero loose `.tf` files in root.
```text
corp-azure-basic-vnet-subnets-nsg/
├── .gitignore
├── .tflint.hcl
├── README.md
├── environments/
│   ├── dev/
│   └── prod/
└── modules/
    ├── azurerm_resource_group/
    ├── azurerm_virtual_network/
    └── azurerm_network_security_group/
```

## Quick Start
```bash
cd environments/dev
terraform init
terraform plan -out=dev.tfplan
terraform apply dev.tfplan
```
