variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "hyperact-tf"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "uksouth"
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

variable "storage_account_name" {
  description = "ADLS Gen2 storage account name"
  type        = string
  default     = "hypercattfstorage"
}

variable "adf_name" {
  description = "Azure Data Factory name"
  type        = string
  default     = "hypercat-tf-adf"
}

variable "keyvault_name" {
  description = "Key Vault name"
  type        = string
  default     = "hypercat-tf-kv"
}

variable "databricks_name" {
  description = "Databricks workspace name"
  type        = string
  default     = "hypercat-tf-databricks"
}

variable "synapse_name" {
  description = "Synapse workspace name"
  type        = string
  default     = "hypercat-tf-synapse"
}

variable "tenant_id" {
  description = "Azure tenant ID"
  type        = string
  default     = "60e31c1d-fc60-4780-a4c9-9fd7e64047c9"
}