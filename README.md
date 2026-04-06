# Hypercat Azure Data Platform

An end-to-end enterprise-grade data engineering project migrating data from an on-premises PostgreSQL database to Azure Cloud using the **Medallion Architecture** (Bronze/Silver/Gold), orchestrated with Azure Data Factory, transformed with Databricks, and served via Azure Synapse Analytics and Power BI.

---

## Architecture Overview

```
On-Premises PostgreSQL
        │
        │  ADF + Self-hosted Integration Runtime (SHIR)
        ▼
┌─────────────────────────────────────────────────────┐
│              Azure Data Lake Storage Gen2            │
│                                                     │
│  Bronze Layer          Silver Layer    Gold Layer   │
│  (Raw Parquet)   →    (Delta Lake)  → (Delta Lake)  │
│  Full + Incremental    Cleansed        Aggregated   │
└─────────────────────────────────────────────────────┘
        │                    │               │
        │              Databricks             │
        │         (PySpark Transforms)        │
        │                                    ▼
        │                         Azure Synapse Analytics
        │                         (Serverless SQL Pool)
        │                                    │
        │                                    ▼
        │                              Power BI Dashboard
        │
Azure Data Factory (Orchestration)
├── Full load pipeline
├── Incremental pipelines (watermark pattern)
└── Master orchestrator (daily midnight trigger)
```

---

## Tech Stack

| Layer | Technology |
|---|---|
| Source | PostgreSQL (on-premises) |
| Ingestion | Azure Data Factory + SHIR |
| Storage | Azure Data Lake Storage Gen2 |
| Transformation | Databricks (PySpark + Delta Lake) |
| Orchestration | Azure Data Factory |
| Serving | Azure Synapse Analytics (Serverless SQL) |
| Visualisation | Power BI |
| Security | Azure Key Vault |
| Infrastructure | Terraform |
| Monitoring | Azure Monitor + Email Alerts |
| Version Control | Git + GitHub |

---

## Project Structure

```
hypercat-azure-data-platform/
├── terraform/
│   ├── main.tf              # Provider and resource group
│   ├── variables.tf         # Input variables
│   ├── storage.tf           # ADLS Gen2 + containers
│   ├── datafactory.tf       # ADF + SHIR + role assignments
│   ├── keyvault.tf          # Key Vault + RBAC
│   ├── databricks.tf        # Databricks workspace
│   ├── synapse.tf           # Synapse workspace
│   └── outputs.tf           # Output values
├── notebooks/
│   ├── nb_silver_transform_dev.py    # Bronze → Silver
│   ├── nb_gold_transform_dev.py      # Silver → Gold
│   ├── nb_gold_analytics_dev.py      # Analytics queries
│   └── nb_data_quality_checks_dev.py # DQ validation
├── sql/
│   ├── create_tables.sql             # PostgreSQL DDL
│   ├── watermark.sql                 # Watermark table + function
│   └── synapse_views.sql             # Gold layer views
└── README.md
```

---

## Medallion Architecture

### Bronze Layer — Raw Ingestion
- Raw data landed as **Parquet** files in ADLS Gen2
- No transformations applied — source of truth
- Partitioned by table name and date for incremental loads
- Full load: `bronze/{table}/{table}.parquet`
- Incremental: `bronze/{table}/incremental/yyyy/MM/dd/{table}.parquet`

### Silver Layer — Cleansed Data
- Written as **Delta Lake** format with ACID transactions
- Transformations applied:
  - Deduplication on primary keys
  - Type casting (dates, decimals, integers)
  - Null handling and schema standardisation
  - Derived columns (e.g. `full_name`)
- Supports time travel via Delta versioning

### Gold Layer — Business-ready Analytics
- Multi-table joins producing analytical datasets
- Four Gold tables:
  - `revenue_by_region_category` — 77 rows
  - `store_performance` — 10 rows
  - `customer_lifetime_value` — 154 rows
  - `product_performance` — 20 rows

---

## Data Pipeline

### ADF Pipelines

| Pipeline | Type | Description |
|---|---|---|
| `pl_ingest_bronze_dev` | Full load | Copies all 5 tables PostgreSQL → Bronze |
| `pl_incremental_stores_dev` | Incremental | Watermark-based load for stores |
| `pl_incremental_products_dev` | Incremental | Watermark-based load for products |
| `pl_incremental_customers_dev` | Incremental | Watermark-based load for customers |
| `pl_incremental_orders_dev` | Incremental | Watermark-based load for orders |
| `pl_incremental_order_items_dev` | Incremental | Watermark-based load for order_items |
| `pl_master_orchestrator_dev` | Orchestrator | Chains all 5 incremental pipelines |

### Incremental Load Pattern (Watermark)

```
1. Read last_watermark from watermark table
2. Get MAX(updated_at) from source table → new_watermark
3. Copy WHERE updated_at > last_watermark AND updated_at <= new_watermark
4. Update watermark table with new_watermark
```

### Scheduling
- Master orchestrator runs daily at **midnight UTC**
- Trigger: `tr_daily_midnight_dev`
- Email alerts via Azure Monitor on any pipeline failure

---

## Dataset

UK retail scenario with 5 tables:

| Table | Rows | Description |
|---|---|---|
| stores | 10 | 10 UK branches across 5 regions |
| products | 32 | 4 categories: Electronics, Clothing, Food, Home |
| customers | 800 | Loyalty tiers: Bronze, Silver, Gold, Platinum |
| orders | 3,500 | Orders with status, payment, discount |
| order_items | 10,470 | Line items linking orders to products |

Data split into 3 batches for incremental load testing:
- Batch 1: Jan–Dec 2023
- Batch 2: Jan–Jun 2024
- Batch 3: Jul–Dec 2024

---

## Data Quality Framework

Six automated checks run after each transformation:

| Check | Description |
|---|---|
| Row count validation | Silver row count ≤ Bronze row count |
| Null primary keys | Zero nulls on all primary key columns |
| Duplicate primary keys | Zero duplicates across all tables |
| Referential integrity | No orphaned foreign key references |
| Business rules | Positive prices, valid discounts, no future dates |
| Gold layer validation | Silver and Gold revenue totals match exactly |

**Result: £176,749.73 Silver revenue = £176,749.73 Gold revenue (£0.00 variance)**

---

## Key Business Insights

From the Power BI dashboard:

- **East region** leads with £58,180 revenue across 224 orders
- **Electronics** accounts for **79.68%** of total revenue (£140,829)
- **Laptop Pro 15** is the top product at £85,149 from just 29 orders
- **Silver loyalty tier** generates the most revenue (£55,889) despite not being the top tier
- **Cambridge Branch** is the top performing store (£30,670)
- **Bristol Branch** has the highest average order value at £325

---

## Infrastructure as Code (Terraform)

### Resources provisioned

```
azurerm_resource_group
azurerm_storage_account (ADLS Gen2, HNS enabled)
azurerm_storage_container × 4 (bronze, silver, gold, synapse)
azurerm_storage_data_lake_gen2_filesystem
azurerm_data_factory (System Assigned Managed Identity)
azurerm_data_factory_integration_runtime_self_hosted
azurerm_key_vault (RBAC enabled)
azurerm_databricks_workspace
azurerm_synapse_workspace
azurerm_role_assignment × 4
```

### Deploy from scratch

```bash
# Clone the repo
git clone https://github.com/Decupe/hypercat-azure-data-platform.git
cd hypercat-azure-data-platform/terraform

# Login to Azure
az login
az account set --subscription "your-subscription-id"

# Deploy infrastructure
terraform init
terraform plan
terraform apply

# Destroy when done
terraform destroy
```

---

## Security

| Component | Approach |
|---|---|
| Storage access | ADF Managed Identity → Storage Blob Data Contributor |
| Key Vault access | RBAC (Key Vault Secrets User) |
| Databricks → ADLS | OAuth via Service Principal |
| Secrets storage | Azure Key Vault (never hardcoded) |
| Git | .gitignore excludes tfstate and tfvars |

---

## Prerequisites

- Azure subscription (free tier works)
- PostgreSQL installed locally
- Azure CLI
- Terraform >= 1.5.0
- Databricks (trial tier)
- Power BI Desktop

---

## Author

**Samuel Igwilo**
Senior Data Engineer | MSc Data Science & AI
Poole, Dorset, England

- GitHub: [Decupe](https://github.com/Decupe)
- LinkedIn: [Samuel Igwilo](https://linkedin.com/in/samuel-igwilo)

---

## Technologies & Skills Demonstrated

`Azure Data Factory` `ADLS Gen2` `Databricks` `Delta Lake` `PySpark`
`Azure Synapse Analytics` `Power BI` `Azure Key Vault` `Azure Monitor`
`Terraform` `PostgreSQL` `Python` `SQL` `Medallion Architecture`
`Incremental Load` `Watermark Pattern` `Data Quality` `CI/CD`
