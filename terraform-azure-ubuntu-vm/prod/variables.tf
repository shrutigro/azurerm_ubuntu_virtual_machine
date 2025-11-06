variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "location" {
  description = "The Azure region to deploy resources"
  type        = string
}

variable "vnet_name" {
  description = "The name of the virtual network"
  type        = string
}

variable "subnet_name" {
  description = "The name of the subnet"
  type        = string
}

variable "public_ip_name" {
  description = "The name of the public IP"
  type        = string
}

variable "nic_name" {
  description = "The name of the network interface"
  type        = string
}

variable "os_disk_name" {
  description = "The name of the OS disk"
  type        = string
}

variable "vm_config" {
  description = "Configuration for the VM including size and image version"
  type = map(object({
    size       = string
    image      = string
    admin_username = string
    admin_password = string
  }))
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
}