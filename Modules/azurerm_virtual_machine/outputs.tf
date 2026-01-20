output "frontend_public_ip" {
  value = azurerm_public_ip.pip["dev-vm-frontend"].ip_address
}

output "backend_public_ip" {
  value = azurerm_public_ip.pip["dev-vm-backend"].ip_address
}

output "vm_public_ips" {
  value = {
    frontend = azurerm_public_ip.pip["dev-vm-frontend"].ip_address
    backend  = azurerm_public_ip.pip["dev-vm-backend"].ip_address
  }
}