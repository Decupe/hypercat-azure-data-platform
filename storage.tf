# ADLS Gen2 Storage Account
resource "azurerm_storage_account" "hypercat" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.hypercat.name
  location                 = azurerm_resource_group.hypercat.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  is_hns_enabled           = true  # Enables ADLS Gen2

  tags = var.tags
}

# Bronze container
resource "azurerm_storage_container" "bronze" {
  name                  = "bronze"
  storage_account_name  = azurerm_storage_account.hypercat.name
  container_access_type = "private"
}

# Silver container
resource "azurerm_storage_container" "silver" {
  name                  = "silver"
  storage_account_name  = azurerm_storage_account.hypercat.name
  container_access_type = "private"
}

# Gold container
resource "azurerm_storage_container" "gold" {
  name                  = "gold"
  storage_account_name  = azurerm_storage_account.hypercat.name
  container_access_type = "private"
}

# Synapse container
resource "azurerm_storage_container" "synapse" {
  name                  = "synapse"
  storage_account_name  = azurerm_storage_account.hypercat.name
  container_access_type = "private"
}