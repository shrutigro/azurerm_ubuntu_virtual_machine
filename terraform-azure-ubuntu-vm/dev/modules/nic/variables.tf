variable "nic_config" {
  description = "Map of NIC configurations, keyed by VM name."
  type        = map(any)
}

variable "prefix" {
  description = "Prefix for naming resources."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet."
  type        = string
}

variable "public_ip_id" {
  description = "ID of the public IP address."
  type        = string
}
