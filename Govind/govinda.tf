resource "azurerm_storage_account" "rahul2" {
  name                     = "rahulstorage01082025111"
  resource_group_name      = "akash2"
  location                 = "east us"
  account_tier             = "Standard"
  account_replication_type = "GRS"
  depends_on = [ azurerm_resource_group.resource_group ]

}