variable "vnet_name" {
  description = "The name of the Virtual Network."
  type        = string
}

variable "address_space" {
  description = "The address space for the Virtual Network."
  type        = list(string)
}

variable "location" {
  description = "The Azure location where the Virtual Network will be created."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the Virtual Network."
  type        = map(string)
  default     = {}
}