module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rg_name     = var.rg_name
  rg_location = var.rg_location
}

module "storage_account" {
  source = "../../modules/azurerm_storage_account"
  stg_name            = var.stg_name
  rg_name             = var.rg_name
  rg_location         = var.rg_location

  depends_on = [ module.resource_group ]
}

module "virtual_network" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_virtual_network"
  vnet_name = var.vnet_name
  rg_name = var.rg_name
  rg_location = var.rg_location
  address_space = var.address_space
}

module "subnet" {
  depends_on = [ module.resource_group, module.virtual_network ]
  source = "../../modules/azurerm_subnet"
  subnet_name = var.subnet_name
  rg_name = var.rg_name
  vnet_name = var.vnet_name
  address_prefixes = var.address_prefixes
}

module "virtual_machine" {
  depends_on = [ module.resource_group, module.virtual_network, module.subnet]
  source = "../../modules/azurerm_virtual_machine"
  nic_name = var.nic_name
  rg_location = var.rg_location
  rg_name = var.rg_name
  vm_name = var.vm_name
  vm_size = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password
  vnet_name = var.vnet_name
  subnet_name = var.subnet_name
  public_ip_name = var.public_ip_name
  nsg_name = var.nsg_name
}
