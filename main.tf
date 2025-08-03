provider "azurerm" {
  features {}
  client_id       = "cf3c3a45-2dd3-4b69-9e52-4fbbf0ca1a82"
  client_secret   = var.client_secret
  tenant_id       = "6e50f09f-da0d-487a-823d-a7a59c245dee"
  subscription_id = "591064dd-dcf4-4f87-8d58-63476717257f"
}

resource "azurerm_resource_group" "rg01" {
  name = var.name
  location = var.location_name
}