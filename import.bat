@echo off
REM ============================================================
REM Hypercat Data Platform — Terraform Import Script
REM Windows batch version — run from C:\hypercat-terraform
REM ============================================================

SET SUB=702b5c28-d763-4bdb-bd00-9ca4a21ff06d
SET RG=Hyperact

echo ============================================================
echo   HYPERCAT TERRAFORM IMPORT
echo   Importing existing Azure resources into Terraform state
echo ============================================================

echo.
echo [1/11] Importing Resource Group...
terraform import azurerm_resource_group.hypercat /subscriptions/%SUB%/resourceGroups/%RG%

echo.
echo [2/11] Importing Storage Account...
terraform import azurerm_storage_account.hypercat /subscriptions/%SUB%/resourceGroups/%RG%/providers/Microsoft.Storage/storageAccounts/hyperactstorage

echo.
echo [3/11] Importing Storage Containers...
terraform import azurerm_storage_container.bronze https://hyperactstorage.blob.core.windows.net/bronze
terraform import azurerm_storage_container.silver https://hyperactstorage.blob.core.windows.net/silver
terraform import azurerm_storage_container.gold https://hyperactstorage.blob.core.windows.net/gold
terraform import azurerm_storage_container.synapse https://hyperactstorage.blob.core.windows.net/synapse

echo.
echo [4/11] Importing Synapse Gen2 Filesystem...
terraform import azurerm_storage_data_lake_gen2_filesystem.synapse https://hyperactstorage.dfs.core.windows.net/synapse

echo.
echo [5/11] Importing Azure Data Factory...
terraform import azurerm_data_factory.hypercat /subscriptions/%SUB%/resourceGroups/%RG%/providers/Microsoft.DataFactory/factories/hypercatADF

echo.
echo [6/11] Importing SHIR...
terraform import azurerm_data_factory_integration_runtime_self_hosted.shir /subscriptions/%SUB%/resourceGroups/%RG%/providers/Microsoft.DataFactory/factories/hypercatADF/integrationruntimes/HyperactDB

echo.
echo [7/11] Importing Key Vault...
terraform import azurerm_key_vault.hypercat /subscriptions/%SUB%/resourceGroups/%RG%/providers/Microsoft.KeyVault/vaults/hypercat-keyvault

echo.
echo [8/11] Importing Databricks Workspace...
terraform import azurerm_databricks_workspace.hypercat /subscriptions/%SUB%/resourceGroups/%RG%/providers/Microsoft.Databricks/workspaces/hypercat-databricks

echo.
echo [9/11] Importing Synapse Workspace...
terraform import azurerm_synapse_workspace.hypercat /subscriptions/%SUB%/resourceGroups/%RG%/providers/Microsoft.Synapse/workspaces/hypercat-synapse

echo.
echo [10/11] Importing Action Group...
terraform import azurerm_monitor_action_group.hypercat /subscriptions/%SUB%/resourceGroups/%RG%/providers/microsoft.insights/actionGroups/ag-hypercat-alerts-dev

echo.
echo [11/11] Importing Alert Rule...
terraform import azurerm_monitor_metric_alert.adf_pipeline_failed /subscriptions/%SUB%/resourceGroups/%RG%/providers/Microsoft.Insights/metricAlerts/alert-adf-pipeline-failed-dev

echo.
echo ============================================================
echo   IMPORT COMPLETE — Now run: terraform plan
echo   Goal: Plan: 0 to add, 0 to change, 0 to destroy
echo ============================================================
pause
