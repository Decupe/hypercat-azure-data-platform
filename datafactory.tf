# ============================================================
# Hypercat Data Platform — Azure Data Factory
# ============================================================

resource "azurerm_data_factory" "hypercat" {
  name                = var.adf_name
  location            = azurerm_resource_group.hypercat.location
  resource_group_name = azurerm_resource_group.hypercat.name

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

# ── Grant ADF Managed Identity access to ADLS Gen2 ───────────
resource "azurerm_role_assignment" "adf_storage" {
  scope                = azurerm_storage_account.hypercat.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_data_factory.hypercat.identity[0].principal_id
  depends_on           = [azurerm_data_factory.hypercat]
}

# ── Self-hosted Integration Runtime ──────────────────────────
resource "azurerm_data_factory_integration_runtime_self_hosted" "shir" {
  name            = "HyperactDB"
  data_factory_id = azurerm_data_factory.hypercat.id
}
