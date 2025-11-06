variable "azure_region" {
  description = "The Azure region where resources will be deployed."
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "environment" {
  description = "The environment for the deployment (dev, uat, prod)."
  type        = string
}

variable "vm_configurations" {
  description = "A map of VM configurations for different environments."
  type        = map(object({
    vm_size     = string
    os_version  = string
    admin_user  = string
    admin_password = string
  }))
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
  description = "The name of the public IP address."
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

variable "tags" {
  description = "A map of tags to assign to resources."
  type        = map(string)
  default     = {}
}