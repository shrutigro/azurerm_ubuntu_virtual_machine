variable "public_ip_name" {
  description = "The name of the public IP resource."
  type        = string
}

variable "public_ip_location" {
  description = "The location/region where the public IP will be created."
  type        = string
}

variable "public_ip_allocation_method" {
  description = "The allocation method for the public IP (Static or Dynamic)."
  type        = string
  default     = "Dynamic"
}

variable "public_ip_sku" {
  description = "The SKU of the public IP (Basic or Standard)."
  type        = string
  default     = "Basic"
}

variable "tags" {
  description = "A map of tags to assign to the public IP resource."
  type        = map(string)
  default     = {}
}