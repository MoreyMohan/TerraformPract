resource "azurerm_network_interface" "nic" {
  name = var.nicName
  resource_group_name = azurerm_resource_group.rg01.name
  location = azurerm_resource_group.rg01.location
  ip_configuration {
    name = "nicIp"
    subnet_id = azurerm_subnet.subNet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.pIp.id
  }
  depends_on = [ azurerm_public_ip.pIp ]
}