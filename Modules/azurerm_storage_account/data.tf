# data "azurerm_storage_account" "storage_account_data" {
#     for_each = var.storage_account_data
#     name                     = each.value.name
#     resource_group_name      = each.value.resource_group_name
# }
