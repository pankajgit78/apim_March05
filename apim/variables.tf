variable "apim_instances" {
  description = "Map of API Management instance configurations. Each key is a unique instance identifier."
  type = map(object({
    # Core APIM properties
    name                = string
    resource_group_name = string
    location            = string
    sku_name            = string
    publisher_name      = string
    publisher_email     = string
    identity_type       = optional(string, "SystemAssigned")
    min_api_version     = optional(string, "2021-08-01")
    zones               = optional(list(string), null)

    # Virtual Network integration
    virtual_network_type = optional(string, "None") # None / External / Internal
    vnet_name            = optional(string, null)
    vnet_rg              = optional(string, null)
    subnet_name          = optional(string, null)

    # Private Endpoint
    enable_private_endpoint = optional(bool, false)
    private_dns_zone_name   = optional(string, null)
    private_dns_zone_rg     = optional(string, null)

    # Diagnostics – Log Analytics
    enable_diagnostics           = optional(bool, true)
    log_analytics_workspace_name = optional(string, null)
    log_analytics_workspace_rg   = optional(string, null)
    diagnostic_log_category_types = optional(list(string), ["GatewayLogs", "WebSocketConnectionLogs"])
    diagnostic_metrics            = optional(list(string), ["AllMetrics"])

    # Application Insights
    enable_app_insights = optional(bool, false)
    app_insights_name   = optional(string, null)
    app_insights_rg     = optional(string, null)

    # Key Vault (referenced by module for role assignment & logger secrets)
    key_vault_name = optional(string, null)
    key_vault_rg   = optional(string, null)

    # Remote services (pass-through to module)
    remote_services = optional(any, {})

    # Optional sub-resource maps (passed directly into module settings)
    apis                = optional(any, {})
    backends            = optional(any, {})
    management_policies = optional(any, {})
    named_values        = optional(any, {})
    products            = optional(any, {})
    global_schemas      = optional(any, {})
    workspaces          = optional(any, {})
    logger_diagnostics  = optional(any, {})

    # Tags
    tags = optional(map(string), {})
  }))

  validation {
    condition = alltrue([
      for k, v in var.apim_instances :
      contains(["None", "External", "Internal"], v.virtual_network_type)
    ])
    error_message = "virtual_network_type must be one of: None, External, Internal."
  }

  validation {
    condition = alltrue([
      for k, v in var.apim_instances :
      v.virtual_network_type == "None" || (v.vnet_name != null && v.vnet_rg != null && v.subnet_name != null)
    ])
    error_message = "vnet_name, vnet_rg, and subnet_name are required when virtual_network_type is External or Internal."
  }

  validation {
    condition = alltrue([
      for k, v in var.apim_instances :
      !v.enable_private_endpoint || (v.private_dns_zone_name != null && v.private_dns_zone_rg != null)
    ])
    error_message = "private_dns_zone_name and private_dns_zone_rg are required when enable_private_endpoint is true."
  }

  validation {
    condition = alltrue([
      for k, v in var.apim_instances :
      !v.enable_diagnostics || (v.log_analytics_workspace_name != null && v.log_analytics_workspace_rg != null)
    ])
    error_message = "log_analytics_workspace_name and log_analytics_workspace_rg are required when enable_diagnostics is true."
  }

  validation {
    condition = alltrue([
      for k, v in var.apim_instances :
      !v.enable_app_insights || (v.app_insights_name != null && v.app_insights_rg != null)
    ])
    error_message = "app_insights_name and app_insights_rg are required when enable_app_insights is true."
  }
}