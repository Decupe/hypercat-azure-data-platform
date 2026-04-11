# ============================================================
# Hypercat Data Platform — Variables
# ============================================================

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
  default     = "702b5c28-d763-4bdb-bd00-9ca4a21ff06d"
}

variable "tenant_id" {
  description = "Azure tenant ID"
  type        = string
  default     = "60e31c1d-fc60-4780-a4c9-9fd7e64047c9"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "Hyperact"
}

variable "location" {
  description = "Primary Azure region"
  type        = string
  default     = "eastus"
}

variable "synapse_location" {
  description = "Synapse workspace region (deployed in westus2)"
  type        = string
  default     = "westus2"
}

variable "pg_location" {
  description = "PostgreSQL server location"
  type        = string
  default     = "northeurope"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "hypercat"
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {
    environment = "dev"
    project     = "hypercat"
    owner       = "samuel-igwilo"
    managed_by  = "terraform"
  }
}

# ── Resource names matching existing Azure resources ──────────
variable "storage_account_name" {
  description = "ADLS Gen2 storage account name"
  type        = string
  default     = "hyperactstorage"
}

variable "adf_name" {
  description = "Azure Data Factory name"
  type        = string
  default     = "hypercatADF"
}

variable "keyvault_name" {
  description = "Key Vault name"
  type        = string
  default     = "hypercat-keyvault"
}

variable "databricks_name" {
  description = "Databricks workspace name"
  type        = string
  default     = "hypercat-databricks"
}

variable "synapse_name" {
  description = "Synapse workspace name"
  type        = string
  default     = "hypercat-synapse"
}

variable "action_group_name" {
  description = "Azure Monitor action group name"
  type        = string
  default     = "ag-hypercat-alerts-dev"
}

variable "alert_rule_name" {
  description = "Azure Monitor alert rule name"
  type        = string
  default     = "alert-adf-pipeline-failed-dev"
}

# ── PostgreSQL (new resource to be added) ─────────────────────
variable "pg_server_name" {
  description = "PostgreSQL flexible server name"
  type        = string
  default     = "hypercat-pg-dev"
}

variable "pg_admin_username" {
  description = "PostgreSQL administrator username"
  type        = string
  default     = "pgadmin"
}

variable "pg_admin_password" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
  default     = "Hypercat@2024!"
}
