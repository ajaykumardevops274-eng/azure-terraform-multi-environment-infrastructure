resource_groups = {

  rg1 = {
    name     = "Hp-new-devrg"
    location = "canadaeast"
  }
}

vnet = {

  vnet1 = {
    name                = "Hp-new-devvnet"
    resource_group_name = "Hp-new-devrg"
    location            = "canadaeast"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {

  subnet1 = {
    name                 = "Hp-new-devsubnet"
    resource_group_name  = "Hp-new-devrg"
    virtual_network_name = "Hp-new-devvnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

virtual_machines = {

  vm1 = {
    name                 = "Hp-new-linux-devvm"
    location             = "canadaeast"
    resource_group_name  = "Hp-new-devrg"
    virtual_network_name = "Hp-new-devvnet"
    subnet_name          = "Hp-new-devsubnet"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    # admin_password       = "Password@12345"
  }
}

# password = "Password@12345"