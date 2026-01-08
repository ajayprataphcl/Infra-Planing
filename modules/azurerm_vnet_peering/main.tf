resource "azurerm_virtual_network_peering" "vnetpeering-1" {
  for_each = var.vnetpeerings
  name                      = each.value.name
  resource_group_name       = each.value.resource_group_name
  virtual_network_name      = each.value.virtual_network_name
  remote_virtual_network_id = each.value.remote_virtual_network_id
}

variable "vnetpeerings" {
  type = map(object({
      name                      = string
  resource_group_name       = string
  virtual_network_name      = string
  remote_virtual_network_id = string
  }))
  
}

