module "azurerm_resource_group" {
  resource_groups = var.resource_groups
  source          = "../../module/resource group"
}

module "azurerm_virtual_network" {
    depends_on = [module.azurerm_resource_group]
  vnet   = var.vnet
  source = "../../module/virtual network"
}

module "azurerm_subnet" {
    depends_on = [module.azurerm_virtual_network]
  subnets = var.subnets
  source  = "../../module/subnet"
}

module "azurerm_linux_virtual_machine" {
    depends_on = [module.azurerm_subnet]
  virtual_machines = var.virtual_machines
  source           = "../../module/Virtual machine"
  password = var.password
}