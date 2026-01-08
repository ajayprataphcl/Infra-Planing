module "rg" {
  source = "../../modules/azurerm_resources_group"
  rgs    = var.rgs

}
module "stg" {
  source     = "../../modules/azurerm_storage-account"
  stgs       = var.stgs
  depends_on = [module.rg]
}
module "container" {
  source     = "../../modules/azurerm_container"
  containers = var.containers
  stg_ids    = module.stg.stg_ids
  depends_on = [module.stg, module.rg]

}
module "vnet" {
  source     = "../../modules/azurerm_vnet"
  vnets      = var.vnets
  depends_on = [module.rg]

}
module "subnet" {
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
  depends_on = [module.rg, module.vnet]


}
module "nsg" {
  source     = "../../modules/azurerm_network_securitygroup"
  nsgs       = var.nsgs
  depends_on = [module.rg, module.vnet]

}
module "association" {
  source       = "../../modules/azurerm_nsgsubnet_association"
  associations = var.associations
  depends_on   = [module.subnet, module.nsg]
  subnet_ids   = module.subnet.subnet_ids
  nsg_ids      = module.nsg.nsg_ids

}
module "pip" {
  source     = "../../modules/azurerm_publicip"
  pips       = var.pips
  depends_on = [module.subnet, module.nsg, module.vnet]

}
# module "nic" {
#   source     = "../../modules/azurerm_nic"
#   nics       = var.nics
#   depends_on = [module.subnet, module.vnet, module.rg]
#   subnet_ids = module.subnet.subnet_ids
#   pip_ids = module.pip.pip_ids


# }
module "nic" {
  source     = "../../modules/azurerm_nic"
   depends_on = [module.subnet, module.vnet, module.rg]
  nics       = var.nics
  subnet_ids = module.subnet.subnet_ids
  pip_ids    = module.pip.pip_ids
}

module "vms" {
  source     = "../../modules/azurerm_virtual_machine"
  vms        = var.vms
  depends_on = [module.nic, module.rg]
  nic_ids    = module.nic.nic_ids

}

