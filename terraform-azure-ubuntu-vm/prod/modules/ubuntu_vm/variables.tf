variable "vm_name" {
  description = "The name of the Ubuntu VM."
  type        = string
}

variable "vm_size" {
  description = "The size of the Ubuntu VM."
  type        = string
}

variable "admin_username" {
  description = "The admin username for the Ubuntu VM."
  type        = string
}

variable "admin_password" {
  description = "The admin password for the Ubuntu VM."
  type        = string
  sensitive   = true
}

variable "image_reference" {
  description = "The image reference for the Ubuntu VM."
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
}

variable "network_interface_id" {
  description = "The ID of the network interface to associate with the VM."
  type        = string
}

variable "os_disk_name" {
  description = "The name of the OS disk."
  type        = string
}

variable "os_disk_size_gb" {
  description = "The size of the OS disk in GB."
  type        = number
}

variable "public_ip_id" {
  description = "The ID of the public IP address associated with the VM."
  type        = string
}