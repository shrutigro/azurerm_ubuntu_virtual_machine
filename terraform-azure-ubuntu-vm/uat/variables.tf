variable "region" {
  description = "The Azure region to deploy resources."
  type        = string
}

variable "vm_size" {
  description = "The size of the VM."
  type        = string
}

variable "image_version" {
  description = "The version of the Ubuntu image to use."
  type        = string
}

variable "vm_configurations" {
  description = "A map of VM configurations for the UAT environment."
  type        = map(object({
    size        = string
    os_version  = string
  }))
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "vnet_name" {
  description = "The name of the virtual network."
  type        = string
}

variable "subnet_name" {
  description = "The name of the subnet."
  type        = string
}

variable "public_ip_name" {
  description = "The name of the public IP."
  type        = string
}

variable "nic_name" {
  description = "The name of the network interface card."
  type        = string
}

variable "os_disk_name" {
  description = "The name of the OS disk."
  type        = string
}