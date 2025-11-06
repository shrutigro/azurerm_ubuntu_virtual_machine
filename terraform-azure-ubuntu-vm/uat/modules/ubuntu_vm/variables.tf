variable "vm_name" {
  description = "The name of the Ubuntu VM"
  type        = string
}

variable "vm_size" {
  description = "The size of the Ubuntu VM"
  type        = string
}

variable "admin_username" {
  description = "The admin username for the Ubuntu VM"
  type        = string
}

variable "admin_password" {
  description = "The admin password for the Ubuntu VM"
  type        = string
  sensitive   = true
}

variable "image_version" {
  description = "The version of the Ubuntu image to use"
  type        = string
}

variable "network_interface_id" {
  description = "The ID of the network interface to associate with the VM"
  type        = string
}

variable "os_disk_id" {
  description = "The ID of the OS disk to use for the VM"
  type        = string
}

variable "public_ip_address_id" {
  description = "The ID of the public IP address associated with the VM"
  type        = string
}