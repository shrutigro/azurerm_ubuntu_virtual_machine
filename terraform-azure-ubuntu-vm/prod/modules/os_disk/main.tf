resource "azurerm_managed_disk" "os_disk" {
  for_each = var.vm_config

  name              = "${each.key}-os-disk"
  resource_group_name = var.resource_group_name
  location          = var.location
  disk_size_gb     = each.value.disk_size_gb
  create_option     = "FromImage"
  managed_disk_type = each.value.managed_disk_type
}

output "os_disk_id" {
  value = azurerm_managed_disk.os_disk[*].id
}