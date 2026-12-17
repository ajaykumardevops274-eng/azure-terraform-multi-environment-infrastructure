resource_groups = {

  rg1 = {
    name     = "Hp-new-prodrg"
    location = "canadaeast"
  }
}

vnet = {

  vnet1 = {
    name                = "Hp-new-prodvnet"
    resource_group_name = "Hp-new-prodrg"
    location            = "canadaeast"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {

  subnet1 = {
    name                 = "Hp-new-prodsubnet"
    resource_group_name  = "Hp-new-prodrg"
    virtual_network_name = "Hp-new-prodvnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

virtual_machines = {

  vm1 = {
    name                 = "Hp-new-linux-prodvm"
    location             = "canadaeast"
    resource_group_name  = "Hp-new-prodrg"
    virtual_network_name = "Hp-new-prodvnet"
    subnet_name          = "Hp-new-prodsubnet"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    # admin_password       = "Password@12345"
  }
}
