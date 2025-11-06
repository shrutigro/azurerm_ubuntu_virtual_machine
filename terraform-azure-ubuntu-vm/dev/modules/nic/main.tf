resource "azurerm_network_interface" "nic" {
  for_each = var.nic_config

  name                = "${var.prefix}-nic-${each.key}"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "${var.prefix}-ipconfig-${each.key}"
    subnet_id                    = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id         = var.public_ip_id
  }
}