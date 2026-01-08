resource "azurerm_virtual_machine" "vm" {
  for_each              = var.vms
  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  network_interface_ids = [var.nic_ids[each.value.network_interface_ids]]
  vm_size               = each.value.vm_size


  storage_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
  storage_os_disk {
    name              = each.value.os_disk_name
    caching           = each.value.caching
    create_option     = each.value.create_option
    managed_disk_type = each.value.managed_disk_type
  }
  os_profile {
    computer_name  = each.value.computer_name
    admin_username = each.value.admin_password
    admin_password = each.value.admin_password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = {
    environment = each.value.environment
  }
}
variable "nic_ids" {
    type = map(string)
  
}
variable "vms" {
  type = map(object({
    name                            = string
    location                        = string
    resource_group_name             = string
    network_interface_ids           = string
    vm_size                         = string
    publisher                       = string
    offer                           = string
    sku                             = string
    version                         = string
    os_disk_name                    = string
    caching                         = string
    create_option                   = string
    managed_disk_type               = string
    computer_name                   = string
    admin_username                  = string
    admin_password                  = string
    disable_password_authentication = bool
    environment                     = string
  }))

}
