# Synapse Workspace
resource "azurerm_synapse_workspace" "hypercat" {
  name                                 = var.synapse_name
  resource_group_name                  = azurerm_resource_group.hypercat.name
  location                             = azurerm_resource_group.hypercat.location
  storage_data_lake_gen2_filesystem_id = azurerm_storage_data_lake_gen2_filesystem.synapse.id
  sql_administrator_login              = "sqladmin"
  sql_administrator_login_password     = "Hypercat@2024!"

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

# Synapse filesystem
resource "azurerm_storage_data_lake_gen2_filesystem" "synapse" {
  name               = "synapse"
  storage_account_id = azurerm_storage_account.hypercat.id
  depends_on         = [azurerm_storage_account.hypercat]
}

# Grant Synapse access to ADLS Gen2
resource "azurerm_role_assignment" "synapse_storage" {
  scope                = azurerm_storage_account.hypercat.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_synapse_workspace.hypercat.identity[0].principal_id
  depends_on           = [azurerm_synapse_workspace.hypercat]
}