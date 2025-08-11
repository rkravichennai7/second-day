provider "azurerm" {
  # Configuration options
  subscription_id = "5e4fafbb-ef69-4e17-8835-68030d81f758"
  features {}
}
# Terraform Block hai jo Microsoft Azure cloud ka use kar raha hai
terraform { 
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.37.0"
    }
  }
}
resource "azurerm_resource_group" "resource_group" {
  name     = "aakash3"
  location = "east us"
}


resource "azurerm_storage_account" "rahul" {
  name                     = "rahulstorage31072025111"
  resource_group_name      = azurerm_resource_group.resource_group.name
  location                 = azurerm_resource_group.resource_group.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

}