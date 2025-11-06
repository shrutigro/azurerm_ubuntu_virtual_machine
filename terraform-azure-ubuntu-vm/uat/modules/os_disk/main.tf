resource "azurerm_managed_disk" "os_disk" {
  for_each = var.vm_config

  name                 = "${each.key}-os-disk"
  resource_group_name  = var.resource_group_name
  location             = var.location
  disk_size_gb        = each.value.disk_size
  create_option        = "FromImage"
  managed_disk_type    = each.value.disk_type

  # Optional: Specify the image reference if needed
  # image_reference {
  #   publisher = each.value.image_publisher
  #   offer     = each.value.image_offer
  #   sku       = each.value.image_sku
  #   version   = each.value.image_version
  # }
}

output "os_disk_id" {
  value = azurerm_managed_disk.os_disk[*].id
}