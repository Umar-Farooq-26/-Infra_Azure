module "RG" {
  source = "../Modules/azurerm_resource_group"

  resource_group = var.resource_group_dev
}

# module "storage_account" {
#   source = "../../Modules/azurerm_storage_account"

#   depends_on = [module.RG]

#   my_storage_account = var.storage_account_dev

# }

module "vnet" {
  source = "../Modules/azurerm_virtual_network"

  depends_on = [module.RG]

  vnet-app = var.vnet_dev
}

module "vm" {
  source = "../Modules/azurerm_virtual_machine"

  depends_on      = [module.RG, module.vnet, module.nsg, module.key_vault]
  virtual_machine = var.vm_dev
}

output "vm_public_ips" {
  description = "Public IPs of all VMs"
  value       = module.vm.vm_public_ips
}


# module "sql_server" {

#   depends_on = [module.RG, module.key_vault]
#   source     = "../../Modules/azurerm_sql_server"

#   sql_server = var.sql_server_dev
# }

# module "sql_database" {

#   depends_on = [module.sql_server]
#   source     = "../../Modules/azurerm_sql_database"

#   sql_databases = var.sql_database_dev
# }

module "nsg" {
  depends_on = [module.RG]

  source                 = "../Modules/azurerm_network_security_group"
  network_security_group = var.nsg_dev

}

module "key_vault" {
  depends_on = [module.RG]

  source = "../Modules/azurerm_keyVault"
  kv     = var.kv_dev
}

# module "key_vault_secret" {
#   depends_on = [module.RG, module.key_vault]

#   source    = "../Modules/azurerm_keyVault_secrets"
#   kv_secret = var.kv_secret_dev

# }