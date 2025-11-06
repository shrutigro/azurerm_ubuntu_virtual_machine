provider "azurerm" {
  features {}
}

# Resource Group
module "resource_group" {
  source = "./modules/resource_group"
  name   = var.resource_group_name
  location = var.location
}

# Virtual Network
module "vnet" {
  source = "./modules/vnet"
  name   = var.vnet_name
  location = var.location
  resource_group_name = module.resource_group.name
  address_space = var.vnet_address_space
}

# Subnet
module "subnet" {
  source = "./modules/subnet"
  name   = var.subnet_name
  resource_group_name = module.resource_group.name
  vnet_name = module.vnet.name
  address_prefix = var.subnet_address_prefix
}

# Public IP
module "public_ip" {
  source = "./modules/public_ip"
  name   = var.public_ip_name
  resource_group_name = module.resource_group.name
  location = var.location
}

# Network Interface Card
module "nic" {
  source = "./modules/nic"
  name   = var.nic_name
  resource_group_name = module.resource_group.name
  location = var.location
  subnet_id = module.subnet.id
  public_ip_id = module.public_ip.id
}

# OS Disk
module "os_disk" {
  source = "./modules/os_disk"
  name   = var.os_disk_name
  resource_group_name = module.resource_group.name
  location = var.location
  size_gb = var.os_disk_size_gb
}

# Ubuntu VM
module "ubuntu_vm" {
  source = "./modules/ubuntu_vm"
  name   = var.vm_name
  resource_group_name = module.resource_group.name
  location = var.location
  vm_size = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password
  os_disk_id = module.os_disk.id
  nic_id = module.nic.id
}

output "public_ip" {
  value = module.public_ip.ip_address
}

output "vm_id" {
  value = module.ubuntu_vm.vm_id
}