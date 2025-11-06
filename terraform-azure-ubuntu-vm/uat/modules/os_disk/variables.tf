variable "os_disk_size_gb" {
  description = "The size of the OS disk in GB."
  type        = number
  default     = 30
}

variable "os_disk_caching" {
  description = "The caching option for the OS disk."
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