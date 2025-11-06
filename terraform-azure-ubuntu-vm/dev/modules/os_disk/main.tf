resource "azurerm_managed_disk" "os_disk" {
  for_each = var.vm_config

  name              = "${var.prefix}-${each.key}-osdisk"
  resource_group_name = var.resource_group_name
  location          = var.location
  storage_account_type = var.storage_account_type
  disk_size_gb     = each.value.disk_size_gb
  create_option     = "FromImage"
}

output "os_disk_id" {
  value = azurerm_managed_disk.os_disk[*].id
}