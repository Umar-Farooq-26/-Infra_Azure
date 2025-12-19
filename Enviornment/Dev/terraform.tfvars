resource_group_dev = {
  dev-rg-01 = {
    name     = "backend-rg"
    location = "australiaeast"

    # tags = {
    #     environment = "dev"
    #     owner       = "Umar-Farooq"
    # }
  }
}

storage_account_dev = {
  devstorageacc01 = {
    name                     = "backenddevstorage"
    resource_group_name      = "backend-rg"
    location                 = "australiaeast"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnet_dev = {
  dev-vnet-01 = {
    name                = "vnet001"
    resource_group_name = "backend-rg"
    location            = "australiaeast"
    address_space       = ["10.0.0.0/16"]

    subnets = {
      dev-subnet-01 = {
        name             = "frontend-subnet"
        address_prefixes = ["10.0.1.0/24"]

      }

      dev-subnet-02 = {
        name             = "backend-subnet"
        address_prefixes = ["10.0.2.0/24"]

    } }
  }
}

vm_dev = {
  dev-vm-frontend = {
    pip_name            = "dev-pip-frontend"
    resource_group_name = "backend-rg"
    location            = "australiaeast"

    nic_name = "dev-nic-frontend"

    vm_name        = "dev-vm-frontend001"
    vm_size        = "Standard_B2ats_v2"
    admin_username = "adminuser"

    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"

    subnet_name_data = "frontend-subnet"
    vnet_name        = "vnet001"

    nsg_name_data  = "nsg-01"
    key_vault_name = "devkv123456789"

    custom_data = "ngnix.sh"

  }

  dev-vm-backend = {
    pip_name            = "dev-pip-backend"
    resource_group_name = "backend-rg"
    location            = "australiaeast"

    nic_name = "dev-nic-backend"

    vm_name        = "dev-vm-backend001"
    vm_size        = "Standard_B2ats_v2"
    admin_username = "adminuser"

    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"

    subnet_name_data = "backend-subnet"
    vnet_name        = "vnet001"

    nsg_name_data  = "nsg-01"
    key_vault_name = "devkv123456789"

    custom_data = "python&pip.sh"

  }

}

sql_server_dev = {
  dev-sqlserver = {
    name                          = "devsqlserver123456789"
    resource_group_name           = "backend-rg"
    location                      = "australiaeast"
    version                       = "12.0"
    administrator_login           = "adminuser"

    minimum_tls_version           = "1.2"
    key_vault_name                = "devkv123456789"
    key_vault_resource_group_name = "backend-rg"

  }
}

sql_database_dev = {
  dev-sqlDB = {
    name         = "devsqldb01"
    collation    = "SQL_Latin1_General_CP1_CI_AS"
    license_type = "LicenseIncluded"
    max_size_gb  = 2
    sku_name     = "S0"
    enclave_type = "VBS"

    resource_group_name = "backend-rg"
    sql_server_name     = "devsqlserver123456789"

  }
}

nsg_dev = {
  nsg-01 = {
    name                = "nsg-01"
    location            = "australiaeast"
    resource_group_name = "backend-rg"

    sec_rules = {
      allow-ssh = {
        name                       = "allow-ssh"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

      allow-http = {
        name                       = "allow-http"
        priority                   = 200
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

      allow-python = {
        name                       = "allow-python-app"
        priority                   = 300
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "8000"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }
  }
}
}

kv_dev = {
  kv01 = {
    name                       = "devkv123456789"
    location                   = "australiaeast"
    resource_group_name        = "backend-rg"
    sku_name                   = "standard"
    soft_delete_retention_days = 7
    purge_protection_enabled   = false
  }
}

kv_secret_dev = {
  secret01 = {
    name = "practicewithimran"
    # value                = "Pakistan1947*"
    resource_group_name = "backend-rg"
    key_vault_name      = "devkv123456789"
  }
}