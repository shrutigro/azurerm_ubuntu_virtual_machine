variable "location" {
  description = "The Azure region where the resources will be created."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "nic_name" {
  description = "The name of the Network Interface Card."
  type        = string
}

variable "ip_configuration_name" {
  description = "The name of the IP configuration for the NIC."
  type        = string
}

variable "public_ip_address_id" {
  description = "The ID of the public IP address to associate with the NIC."
  type        = string
}

variable "subnet_id" {
  description = "The ID of the subnet to associate with the NIC."
  type        = string
}

variable "enable_accelerated_networking" {
  description = "Enable accelerated networking for the NIC."
  type        = bool
  default     = false
}