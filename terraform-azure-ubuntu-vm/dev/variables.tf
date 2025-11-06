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
  description = "A map of VM configurations for the environment."
  type        = map(object({
    size        = string
    image       = string
    admin_user  = string
    admin_password = string
  }))
}