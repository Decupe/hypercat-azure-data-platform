# ============================================================
# Hypercat Data Platform — Monitoring & Alerts
# ============================================================

resource "azurerm_monitor_action_group" "hypercat" {
  name                = var.action_group_name
  resource_group_name = azurerm_resource_group.hypercat.name
  short_name          = "alerts"
  tags                = var.tags

  email_receiver {
    name                    = "email-samuel_-EmailAction-"
    email_address           = "igwiloprecious806@gmail.com"
    use_common_alert_schema = false
  }

  lifecycle {
    ignore_changes = [
      location,
      short_name,
      email_receiver
    ]
  }
}

resource "azurerm_monitor_metric_alert" "adf_pipeline_failed" {
  name                = var.alert_rule_name
  resource_group_name = azurerm_resource_group.hypercat.name
  scopes              = [azurerm_data_factory.hypercat.id]
  description         = "Fires when any ADF pipeline fails in dev environment"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.DataFactory/factories"
    metric_name      = "PipelineFailedRuns"
    aggregation      = "Count"
    operator         = "GreaterThan"
    threshold        = 0

    dimension {
      name     = "Name"
      operator = "Include"
      values   = ["pl_incremental_stores_dev"]
    }
  }

  action {
    action_group_id = azurerm_monitor_action_group.hypercat.id
  }

  lifecycle {
    ignore_changes = [
      frequency,
      criteria,
      action
    ]
  }
}