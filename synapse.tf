# ============================================================
# Hypercat Data Platform — Synapse Analytics
# ============================================================

resource "azurerm_synapse_workspace" "hypercat" {
  name                = var.synapse_name
  resource_group_name = azurerm_resource_group.hypercat.name
  location            = var.synapse_location
  storage_data_lake_gen2_filesystem_id = "https://hyperactstorage.dfs.core.windows.net/gold"
  sql_administrator_login          = "sqladminuser"
  sql_administrator_login_password = "Hypercat@2024!"

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags

  lifecycle {
    ignore_changes = [
      sql_administrator_login,
      sql_administrator_login_password,
      storage_data_lake_gen2_filesystem_id,
      aad_admin,
      sql_aad_admin,
      managed_virtual_network_enabled,
      sql_identity_control_enabled
    ]
  }
}

resource "azurerm_role_assignment" "synapse_storage" {
  scope                = azurerm_storage_account.hypercat.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = "caa15ee1-049a-460e-be27-e3bfe8481e88"

  lifecycle {
    ignore_changes = [principal_id, scope]
  }
}