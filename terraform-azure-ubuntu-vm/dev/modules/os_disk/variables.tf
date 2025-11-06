variable "os_disk_size_gb" {
  description = "The size of the OS disk in GB."
  type        = number
  default     = 30
}

variable "os_disk_caching" {
  description = "The caching type for the OS disk."
  type        = string
  default     = "ReadWrite"
}

variable "os_disk_type" {
  description = "The type of the OS disk (Standard HDD, Standard SSD, Premium SSD)."
  type        = string
  default     = "Standard SSD"
}

variable "os_disk_name" {
  description = "The name of the OS disk."
  type        = string
}

variable "vm_config" {
  description = "Map of VM configurations, keyed by VM name."
  type        = map(object({
    disk_size_gb = number
  }))
}

variable "prefix" {
  description = "Prefix for naming resources."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "storage_account_type" {
  description = "The type of storage account to use for the managed disk."
  type        = string
  default     = "Standard_LRS"
}