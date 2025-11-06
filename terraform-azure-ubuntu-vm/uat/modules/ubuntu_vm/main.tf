resource "azurerm_linux_virtual_machine" "ubuntu_vm" {
  for_each = var.vm_config

  name                = each.key
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = each.value.size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id,
  ]

  os_disk {
    caching              = "ReadWrite"
    create_option        = "FromImage"
    managed_disk_type    = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = "latest"
  }

  tags = var.tags
}

output "public_ip" {
  value = azurerm_public_ip.public_ip[each.key].ip_address
}

output "vm_id" {
  value = azurerm_linux_virtual_machine.ubuntu_vm[each.key].id
}