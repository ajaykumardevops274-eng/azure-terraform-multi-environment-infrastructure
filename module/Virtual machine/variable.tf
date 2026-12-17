variable "virtual_machines" {
  description = "A map of Linux virtual machines to create"
  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    virtual_network_name = string
    subnet_name          = string
    size                 = string
    admin_username       = string
    admin_password       = string
    os_disk_caching      = optional(string, "ReadWrite")
    os_disk_storage_type = optional(string, "Standard_LRS")
  }))
}

variable "password" {
  description = "VM administrator password"
  type        = string
  sensitive   = true
}
