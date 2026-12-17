resource_groups = {

  rg1 = {
    name     = "Hp-new-qarg"
    location = "canadaeast"
  }
}

vnet = {

  vnet1 = {
    name                = "Hp-new-qa-vnet"
    resource_group_name = "Hp-new-qarg"
    location            = "canadaeast"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {

  subnet1 = {
    name                 = "Hp-new-qa-subnet"
    resource_group_name  = "Hp-new-qarg"
    virtual_network_name = "Hp-new-qa-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

virtual_machines = {

  vm1 = {
    name                 = "Hp-new-linux-qa-vm"
    location             = "canadaeast"
    resource_group_name  = "Hp-new-qarg"
    virtual_network_name = "Hp-new-qa-vnet"
    subnet_name          = "Hp-new-qa-subnet"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    # admin_password       = "Password@12345"
  }
}
