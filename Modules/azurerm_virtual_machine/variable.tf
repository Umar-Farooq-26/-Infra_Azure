variable "virtual_machine" {

    type = map(object({
        pip_name = string
        resource_group_name = string
        location = string

        nic_name = string

        vm_name = string
        vm_size = string
        admin_username = string

        caching = string
        storage_account_type = string

        publisher = string
        offer = string
        sku = string
        version = string

        subnet_name_data = string
        vnet_name = string

        nsg_name_data = string
        key_vault_name = string

        custom_data = string
        
    }))
  
}
