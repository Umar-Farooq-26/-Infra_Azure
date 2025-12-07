resource "azurerm_virtual_network" "vnet" {
    for_each = var.vnet-app

    name = each.value.name
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    address_space = each.value.address_space

    dynamic "subnet" {

        for_each = each.value.subnets
        content {
          name = subnet.value.name
          address_prefixes = subnet.value.address_prefixes
        }
      
    }
  
}

# resource "azurerm_subnet" "subnet" {
#     for_each = var.subnet

#     name = each.value.name
#     resource_group_name = each.value.resource_group_name
#     virtual_network_name = each.value.virtual_network_name
#     address_prefixes = each.value.address_prefixes
  
# }