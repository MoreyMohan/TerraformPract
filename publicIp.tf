resource "azurerm_public_ip" "pIp" {
    name = var.publicIPName
    resource_group_name = azurerm_resource_group.rg01.name
    location = azurerm_resource_group.rg01.location
    allocation_method = "Static"
  
}