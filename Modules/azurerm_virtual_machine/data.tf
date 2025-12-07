data "azurerm_subnet" "subnet_data" {
    for_each = var.virtual_machine
    name                 = each.value.subnet_name_data
    virtual_network_name = each.value.vnet_name
    resource_group_name  = each.value.resource_group_name
}

data "azurerm_network_security_group" "nsg_data" {
    for_each = var.virtual_machine
    name = each.value.nsg_name_data
    resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault" "umarkv_data" {
    for_each = var.virtual_machine

    name = each.value.key_vault_name
    resource_group_name = each.value.resource_group_name
  
}