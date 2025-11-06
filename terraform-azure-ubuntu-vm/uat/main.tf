resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "vnet" {
  source              = "./modules/vnet"
  resource_group_name = azurerm_resource_group.rg.name
  location           = azurerm_resource_group.rg.location
  vnet_name          = var.vnet_name
  address_space      = var.address_space
}

module "subnet" {
  source              = "./modules/subnet"
  resource_group_name = azurerm_resource_group.rg.name
  location           = azurerm_resource_group.rg.location
  subnet_name        = var.subnet_name
  vnet_name          = module.vnet.vnet_name
  subnet_prefix      = var.subnet_prefix
}

module "public_ip" {
  source              = "./modules/public_ip"
  resource_group_name = azurerm_resource_group.rg.name
  location           = azurerm_resource_group.rg.location
  public_ip_name     = var.public_ip_name
}

module "nic" {
  source              = "./modules/nic"
  resource_group_name = azurerm_resource_group.rg.name
  location           = azurerm_resource_group.rg.location
  nic_name           = var.nic_name
  subnet_id          = module.subnet.subnet_id
  public_ip_id       = module.public_ip.public_ip_id
}

module "os_disk" {
  source              = "./modules/os_disk"
  resource_group_name = azurerm_resource_group.rg.name
  location           = azurerm_resource_group.rg.location
  os_disk_name       = var.os_disk_name
  vm_size            = var.vm_size
}

module "ubuntu_vm" {
  source              = "./modules/ubuntu_vm"
  resource_group_name = azurerm_resource_group.rg.name
  location           = azurerm_resource_group.rg.location
  vm_name            = var.vm_name
  nic_id             = module.nic.nic_id
  os_disk_id         = module.os_disk.os_disk_id
  vm_size            = var.vm_size
  admin_username     = var.admin_username
  admin_password     = var.admin_password
}

output "public_ip" {
  value = module.public_ip.public_ip_address
}

output "vm_id" {
  value = module.ubuntu_vm.vm_id
}