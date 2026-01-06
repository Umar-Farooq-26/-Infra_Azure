
resource "azurerm_public_ip" "pip" {
    for_each = var.virtual_machine
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = "Static"

}

resource "azurerm_network_interface" "nic" {

    depends_on = [ azurerm_public_ip.pip ]

    for_each = var.virtual_machine

  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id = data.azurerm_subnet.subnet_data[each.key].id

    private_ip_address_allocation = "Dynamic"

    public_ip_address_id = azurerm_public_ip.pip[each.key].id
  }
}

resource "azurerm_network_interface_security_group_association" "nic_nsg_association" {

    for_each = var.virtual_machine

    network_interface_id      = azurerm_network_interface.nic[each.key].id
    network_security_group_id = data.azurerm_network_security_group.nsg_data[each.key].id
  
}

resource "random_password" "vm_password" {
    for_each = var.virtual_machine

    length           = 16
    special          = true
    min_lower        = 1
    min_upper        = 1
    min_numeric      = 1
    min_special      = 1
    override_special = "_%@*$&#"
  
}

resource "azurerm_key_vault_secret" "vm_linix_password" {

    for_each = var.virtual_machine

    name         = "${each.value.vm_name}-username" # we will discuss tommorrow
    value        = random_password.vm_password[each.key].result # we will discuss tommorrow
    key_vault_id = data.azurerm_key_vault.umarkv_data[each.key].id # we will discuss tommorrow
  
    lifecycle {
    ignore_changes = [value]
  }
}


resource "azurerm_linux_virtual_machine" "vm" {

    for_each = var.virtual_machine
  name                = each.value.vm_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.vm_size
  admin_username = each.value.admin_username # we will discuss tommorrow
  admin_password = random_password.vm_password[each.key].result

  custom_data = base64encode(file(each.value.custom_data))

  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id
  ]


  os_disk {
    caching              = each.value.caching
    storage_account_type = each.value.storage_account_type
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }


}

