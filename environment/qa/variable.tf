variable "resource_groups" {
  description = "A map of resource groups to create"
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnet" {
  description = "A map of virtual networks to create"
  type = map(object({
    name                = string
    address_space       = list(string)
    location            = string
    resource_group_name = string
  }))
}

variable "subnets" {
  description = "A map of subnets to create"
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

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
  }))
}

variable "password" {
  description = "VM administrator password"
  type        = string
  sensitive   = true
}
