resource "azurerm_public_ip" "this" {
  for_each = var.public_ip_config

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = each.value.allocation_method

  tags = var.tags
}

output "public_ip_address" {
  value = azurerm_public_ip.this[*].ip_address
}