variable "resource_group_name" {
  description = "The name of the resource group where the NIC will be created."
  type        = string
}

variable "location" {
  description = "The Azure location where the NIC will be created."
  type        = string
}

variable "nic_name" {
  description = "The name of the Network Interface Card."
  type        = string
}

variable "subnet_id" {
  description = "The ID of the subnet where the NIC will be associated."
  type        = string
}

variable "public_ip_id" {
  description = "The ID of the public IP address to associate with the NIC."
  type        = string
}

variable "ip_configuration_name" {
  description = "The name of the IP configuration for the NIC."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the NIC."
  type        = map(string)
  default     = {}
}