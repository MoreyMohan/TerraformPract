resource "azurerm_virtual_network" "Vnet" {
  name = var.vnetName
  resource_group_name = azurerm_resource_group.rg01.name
  location = azurerm_resource_group.rg01.location
  address_space = var.vnentIp
}

resource "azurerm_subnet" "subNet" {
  name = var.subNetName
  address_prefixes = var.subNetId
  resource_group_name = azurerm_resource_group.rg01.name
  virtual_network_name = azurerm_virtual_network.Vnet.name
}