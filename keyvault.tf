# ============================================================
# Hypercat Data Platform — Key Vault
# ============================================================

resource "azurerm_key_vault" "hypercat" {
  name                      = var.keyvault_name
  location                  = azurerm_resource_group.hypercat.location
  resource_group_name       = azurerm_resource_group.hypercat.name
  tenant_id                 = var.tenant_id
  sku_name                  = "standard"
  enable_rbac_authorization = true
  tags                      = var.tags
}

# ── Grant your user Key Vault Administrator ───────────────────
resource "azurerm_role_assignment" "kv_admin" {
  scope                = azurerm_key_vault.hypercat.id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_client_config.current.object_id
}

# ── Grant ADF access to Key Vault secrets ─────────────────────
resource "azurerm_role_assignment" "adf_kv_secrets" {
  scope                = azurerm_key_vault.hypercat.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_data_factory.hypercat.identity[0].principal_id
  depends_on           = [azurerm_data_factory.hypercat]
}
