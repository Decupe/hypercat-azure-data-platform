# ============================================================
# Hypercat Data Platform — Databricks
# ============================================================

resource "azurerm_databricks_workspace" "hypercat" {
  name                = var.databricks_name
  resource_group_name = azurerm_resource_group.hypercat.name
  location            = azurerm_resource_group.hypercat.location
  sku                 = "trial"
  tags                = var.tags
}
