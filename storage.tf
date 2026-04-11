# ============================================================
# Hypercat Data Platform — Storage
# ============================================================

resource "azurerm_storage_account" "hypercat" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.hypercat.name
  location                 = azurerm_resource_group.hypercat.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
  account_kind             = "StorageV2"
  is_hns_enabled           = true
  allow_nested_items_to_be_public  = false
  cross_tenant_replication_enabled = false
  tags                     = var.tags

  lifecycle {
    ignore_changes = [
      account_replication_type,
      allow_nested_items_to_be_public,
      cross_tenant_replication_enabled
    ]
  }
}

resource "azurerm_storage_container" "bronze" {
  name                  = "bronze"
  storage_account_name  = azurerm_storage_account.hypercat.name
  container_access_type = "private"
}

resource "azurerm_storage_container" "silver" {
  name                  = "silver"
  storage_account_name  = azurerm_storage_account.hypercat.name
  container_access_type = "private"
}

resource "azurerm_storage_container" "gold" {
  name                  = "gold"
  storage_account_name  = azurerm_storage_account.hypercat.name
  container_access_type = "private"
}

resource "azurerm_storage_container" "synapse" {
  name                  = "synapse"
  storage_account_name  = azurerm_storage_account.hypercat.name
  container_access_type = "private"
}

resource "azurerm_storage_data_lake_gen2_filesystem" "synapse" {
  name               = "synapse"
  storage_account_id = azurerm_storage_account.hypercat.id
  depends_on         = [azurerm_storage_account.hypercat]
}