output "public_ips" {
  description = "Public IPs of VMs created by this module"
  value = {
    for vm_key, pip in azurerm_public_ip.pip :
    vm_key => pip.ip_address
  }
}