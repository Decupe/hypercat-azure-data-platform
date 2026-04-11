# ============================================================
# Hypercat Data Platform — Outputs
# ============================================================

output "resource_group_name" {
  value = azurerm_resource_group.hypercat.name
}

output "storage_account_name" {
  value = azurerm_storage_account.hypercat.name
}

output "storage_account_key" {
  value     = azurerm_storage_account.hypercat.primary_access_key
  sensitive = true
}

output "adf_name" {
  value = azurerm_data_factory.hypercat.name
}

output "adf_identity" {
  value = azurerm_data_factory.hypercat.identity[0].principal_id
}

output "shir_primary_key" {
  value     = azurerm_data_factory_integration_runtime_self_hosted.shir.primary_authorization_key
  sensitive = true
}

output "keyvault_uri" {
  value = azurerm_key_vault.hypercat.vault_uri
}

output "databricks_workspace_url" {
  value = azurerm_databricks_workspace.hypercat.workspace_url
}

output "synapse_workspace_name" {
  value = azurerm_synapse_workspace.hypercat.name
}


