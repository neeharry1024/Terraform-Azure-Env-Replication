resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "linux_vm" {
  source = "./modules/linux-vm"

  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  vnet_name           = var.vnet_name
  subnet_name         = var.subnet_name
  vm_name             = var.vm_name
  admin_username      = var.admin_username
  vm_size             = var.vm_size
}
