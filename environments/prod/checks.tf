check "environment_name_validation" {
  assert {
    condition     = var.environment == "prod"
    error_message = "Production environment must be set to prod."
  }
}

check "vnet_address_space_check" {
  assert {
    condition     = alltrue([for v in var.vnets : length(v.address_space) > 0])
    error_message = "Every VNet must have at least one CIDR block."
  }
}
