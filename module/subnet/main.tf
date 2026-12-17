resource "azurerm_subnet" "subnet1" {
  for_each = var.subnets

  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes
}

# output "subnet_ids" {
#   value = {
#     for key, subnet in azurerm_subnet.subnet1 : key => subnet.id
#   }
# }
